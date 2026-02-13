class Todo < ApplicationRecord
  belongs_to :user, foreign_key: :created_by

  has_many :items, dependent: :destroy

  validates :title, presence: true
end