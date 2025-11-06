module ValidationHelper
  def validation_errors(record)
    return unless record.errors.any?

    content_tag :div, id: "error_explanation", class: "bg-red-50 text-red-500 px-3 py-2 font-medium rounded-md mt-3" do
      concat content_tag(:h2, "#{pluralize(record.errors.count, 'error')} prohibited this #{record.model_name.human.downcase} from being saved:")
      concat(content_tag(:ul, class: "list-disc ml-6") do
        record.errors.map { |error| concat content_tag(:li, error.full_message) }
      end)
    end
  end
end