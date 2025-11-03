# This rake task was added by annotate_rb gem.

# Can set `ANNOTATERB_SKIP_ON_DB_TASKS` to be anything to skip this
if Rails.env.development? && ENV["ANNOTATERB_SKIP_ON_DB_TASKS"].nil?
  require "annotate_rb"

  AnnotateRb::Core.load_rake_tasks

  # Hook para executar anotações automaticamente após migrações
  namespace :db do
    %w[migrate migrate:up migrate:down rollback schema:load seed].each do |task_name|
      task task_name do
        puts "🔄 Executando anotações após #{task_name}..."
        Rake::Task["annotate_rb:models"].invoke rescue system("bundle exec annotaterb models")
        puts "✅ Anotações atualizadas!"
      end
    end
  end
end
