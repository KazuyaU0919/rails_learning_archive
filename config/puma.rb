# スレッド数
max_threads_count = Integer(ENV.fetch("RAILS_MAX_THREADS", 5))
min_threads_count = Integer(ENV.fetch("RAILS_MIN_THREADS", max_threads_count))
threads min_threads_count, max_threads_count

# 環境
environment ENV.fetch("RAILS_ENV") { ENV.fetch("RACK_ENV", "production") }

# Render は $PORT での待受が必須
port Integer(ENV.fetch("PORT", 3000))

# マルチプロセス（インスタンスのメモリに応じて）
workers Integer(ENV.fetch("WEB_CONCURRENCY", 2))

# 起動高速化
preload_app!

# bin/rails restart 対応
plugin :tmp_restart

# Worker 起動時にDB再接続（preload_app! との組み合わせで必要）
on_worker_boot do
  ActiveRecord::Base.establish_connection if defined?(ActiveRecord)
end

# Free プラン等での長時間ブートに備えて（任意）
worker_timeout Integer(ENV.fetch("PUMA_WORKER_TIMEOUT", 60)) if ENV["RAILS_ENV"] == "production"
