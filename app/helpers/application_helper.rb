module ApplicationHelper
  # Shared Tailwind classes, so styling changes in one place
  def input_classes
    "w-full rounded-md border border-gray-300 px-3 py-2 " \
    "focus:border-indigo-500 focus:outline-none focus:ring-1 focus:ring-indigo-500"
  end

  def label_classes
    "mb-1 block text-sm font-medium text-gray-700"
  end

  def button_classes
    "w-full cursor-pointer rounded-md bg-indigo-600 px-4 py-2 font-semibold text-white hover:bg-indigo-700"
  end
end
