# == Schema Information
#
# Table name: posts
#
#  id           :integer          not null, primary key
#  active       :boolean
#  content      :text
#  published_at :datetime
#  status       :integer
#  title        :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
require "test_helper"

class PostTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
