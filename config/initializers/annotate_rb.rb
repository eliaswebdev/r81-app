# frozen_string_literal: true

if Rails.env.development?
  begin
    require "annotate_rb"

    # Hook para executar anotações após scaffold e geração de models
    Rails.application.config.generators.after_generate do |files|
      # Verifica se foram gerados arquivos de model ou migration
      model_files = files.select { |file| file.match?(%r{app/models/.*\.rb$}) }
      migration_files = files.select { |file| file.match?(%r{db/migrate/.*\.rb$}) }

      if model_files.any? || migration_files.any?
        puts "🔄 Executando annotate_rb após geração de arquivos..."

        # Executa as anotações após um breve delay
        Thread.new do
          sleep 1 # Tempo para os arquivos serem escritos completamente
          result = system("cd #{Rails.root} && bundle exec annotaterb models")

          if result
            puts "✅ Anotações dos models atualizadas com sucesso!"
          else
            puts "⚠️  Falha ao atualizar anotações dos models"
          end
        end
      end
    end

  rescue LoadError => e
    puts "⚠️ Aviso: gem annotate_rb não está disponível: #{e.message}"
  rescue => e
    puts "⚠️ Erro ao configurar annotate_rb: #{e.message}"
  end
end
