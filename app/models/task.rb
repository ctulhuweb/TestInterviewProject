class Task < ApplicationRecord
  validates :title, presence: true
  validates :description, presence: true

  scope :completed, -> { where(completed: true) }
  scope :pending, -> { where(completed: false) }
  scope :ordered_by_created, -> { order(created_at: :desc) }

  def toggle_completion!
    update!(completed: !completed)
  end
end
