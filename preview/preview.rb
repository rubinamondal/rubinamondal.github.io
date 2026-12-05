# Live preview of the website on your own computer.
#
# Start it with "Preview website (Windows).bat" or "Preview website (Mac).command"
# in the main folder. It builds the site the same way GitHub does, opens it in your
# browser at http://localhost:4000, and rebuilds and refreshes the page by itself
# every time you save a file. Nothing is published: only you can see it.
#
# To stop it, close the window (or press Ctrl+C in it).

ENV["JEKYLL_NO_BUNDLER_REQUIRE"] = "true" # use only the gems in preview/Gemfile
require "jekyll"
require "webrick"

$stdout.sync = true

ROOT = File.expand_path("..", __dir__)
DEST = File.join(ROOT, "_preview_site")
SKIP = %w[_preview_site _site .git .jekyll-cache .sass-cache vendor preview node_modules].freeze

$version = 0
$error = nil
$lock = Mutex.new

def say(msg)
  puts "[#{Time.now.strftime('%H:%M:%S')}] #{msg}"
  $stdout.flush
end

# A fingerprint of every file in the site folder, so we notice any save.
def snapshot
  sig = []
  Dir.glob("**/*", File::FNM_DOTMATCH, base: ROOT).each do |rel|
    next if SKIP.include?(rel.split("/").first)
    path = File.join(ROOT, rel)
    next unless File.file?(path)
    st = File.stat(path)
    sig << "#{rel}|#{st.mtime.to_f}|#{st.size}"
  rescue SystemCallError
    next
  end
  sig.sort.hash
end

def build
  started = Time.now
  config = Jekyll.configuration(
    "source" => ROOT,
    "destination" => DEST,
    "quiet" => true,
    "incremental" => false,
    "watch" => false
  )
  config["exclude"] = (Array(config["exclude"]) + SKIP).uniq
  Jekyll::Site.new(config).process
  $lock.synchronize { $error = nil; $version += 1 }
  say "Updated (#{(Time.now - started).round(1)} s). The browser refreshes by itself."
rescue Exception => e
  raise if e.is_a?(Interrupt)
  message = "#{e.class}: #{e.message}"
  $lock.synchronize { $error = message; $version += 1 }
  say "Couldn't build the site. The browser shows what went wrong:"
  puts "  #{message}"
end

LIVE_JS = <<~JS.freeze
  (function () {
    var seen = null;
    function check() {
      fetch("/__preview/version", { cache: "no-store" })
        .then(function (r) { return r.text(); })
        .then(function (v) {
          if (seen === null) seen = v;
          else if (v !== seen) location.reload();
        })
        .catch(function () {})
        .then(function () { setTimeout(check, 800); });
    }
    check();
  })();
JS

def error_page(message)
  safe = WEBrick::HTMLUtils.escape(message)
  <<~HTML
    <!doctype html><html lang="en"><head><meta charset="utf-8"><title>Preview: something to fix</title>
    <style>body{font:16px/1.5 system-ui,sans-serif;max-width:46rem;margin:3rem auto;padding:0 1rem;color:#222}
    pre{white-space:pre-wrap;background:#fff4e5;border:1px solid #f0c27b;padding:1rem;border-radius:6px}</style></head>
    <body><h1>The site couldn't be built</h1>
    <p>The last file you saved has a mistake. Often it's a missing colon, a missing quote, or wrong indentation
    in a <code>.yml</code> or <code>.md</code> file. Fix it and save: this page will refresh by itself.</p>
    <pre>#{safe}</pre><script src="/__preview/live.js"></script></body></html>
  HTML
end

MIME = WEBrick::HTTPUtils::DefaultMimeTypes.merge(
  "webp" => "image/webp", "svg" => "image/svg+xml", "woff2" => "font/woff2",
  "js" => "text/javascript", "json" => "application/json", "pdf" => "application/pdf"
)

def find_file(path)
  path = WEBrick::HTTPUtils.unescape(path.split("?").first)
  full = File.expand_path(File.join(DEST, path))
  return nil unless full.start_with?(DEST)
  full = File.join(full, "index.html") if File.directory?(full)
  return full if File.file?(full)
  return "#{full}.html" if File.file?("#{full}.html")
  nil
end

def serve(req, res)
  res["Cache-Control"] = "no-store"
  case req.path
  when "/__preview/version"
    res["Content-Type"] = "text/plain"
    res.body = $lock.synchronize { $version.to_s }
    return
  when "/__preview/live.js"
    res["Content-Type"] = "text/javascript"
    res.body = LIVE_JS
    return
  end

  error = $lock.synchronize { $error }
  if error
    res["Content-Type"] = "text/html; charset=utf-8"
    res.body = error_page(error)
    return
  end

  file = find_file(req.path)
  unless file
    res.status = 404
    file = File.join(DEST, "404.html")
    return res.body = "Not found" unless File.file?(file)
  end

  ext = File.extname(file).delete(".").downcase
  res["Content-Type"] = MIME[ext] || "application/octet-stream"
  body = File.binread(file)
  if ext == "html"
    res["Content-Type"] = "text/html; charset=utf-8"
    body = body.force_encoding("UTF-8")
    # Local preview only: plain http on this computer, so don't ask the browser to switch to https.
    body = body.sub("; upgrade-insecure-requests", "")
    tag = %(<script src="/__preview/live.js" defer></script>)
    body = body.include?("</body>") ? body.sub("</body>", "#{tag}</body>") : body + tag
  end
  res.body = body
end

def open_browser(url)
  if Gem.win_platform?
    system("cmd", "/c", "start", "", url)
  elsif RUBY_PLATFORM.include?("darwin")
    system("open", url)
  else
    system("xdg-open", url, out: File::NULL, err: File::NULL)
  end
rescue StandardError
  nil
end

say "Building the site for the first time..."
build

server = nil
port = nil
(4000..4010).each do |p|
  server = WEBrick::HTTPServer.new(
    BindAddress: "127.0.0.1", Port: p,
    Logger: WEBrick::Log.new(File::NULL), AccessLog: []
  )
  port = p
  break
rescue Errno::EADDRINUSE, Errno::EACCES
  next
end
abort "No free port between 4000 and 4010. Close other previews and try again." unless server

server.mount_proc("/") { |req, res| serve(req, res) }
url = "http://localhost:#{port}"

Thread.new do
  last = snapshot
  loop do
    sleep 0.7
    now = snapshot
    next if now == last
    sleep 0.3 # let the editor finish writing
    last = snapshot
    say "Change saved. Rebuilding..."
    build
  end
end

trap("INT") { server.shutdown }
trap("TERM") { server.shutdown }

puts
puts "  Your preview is at #{url}"
puts "  Edit and save any file: the page updates by itself."
puts "  Keep this window open. Close it (or press Ctrl+C) to stop."
puts
open_browser(url) unless ENV["PREVIEW_NO_BROWSER"]
server.start
