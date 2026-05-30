class Answer < ApplicationRecord
  belongs_to :player

  def valid_word?(letter)
    return false if word.blank?
    word[0].downcase == letter.downcase
  end
end
