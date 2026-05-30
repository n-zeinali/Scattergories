class Room < ApplicationRecord
    has_many :players
    has_many :answers, through: :players
end
