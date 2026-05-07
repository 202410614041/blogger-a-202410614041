class Project < ApplicationRecord
  enum :status, { active: 0, completed: 1, archived: 2 }
  validates :name, presence: true
end
