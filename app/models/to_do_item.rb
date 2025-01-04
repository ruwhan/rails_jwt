class ToDoItem < ApplicationRecord
  belongs_to :user

  scope :completed, -> { where(completed: true) }
  scope :incomplete, -> { where(completed: false) }

  validates :title, presence: true
  validates :completed, inclusion: { in: [true, false] }

  scope :owned_by, ->(user_id) { where(user_id: user_id) }
end
