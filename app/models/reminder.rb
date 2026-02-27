class Reminder < ApplicationRecord
  belongs_to :user

 validates :title, :due_at, presence: true
 validates :due_at, presence: true
 validates :priority, inclusion: { in: [ 1, 2, 3 ] }


  scope :overdue, -> { where(completed_at: nil).where("due_at < ?", Time.current).order(due_at: :asc) }
  scope :upcoming, -> { where(completed_at: nil).order(due_at: :asc) }
  scope :done, -> { where.not(completed_at: nil).order(completed_at: :desc) }

  def completed?
    completed_at.present?
  end
end
