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
class Post < ApplicationRecord
  validates :title, presence: true
  validates :content, presence: true
  validates :status, presence: true
end
