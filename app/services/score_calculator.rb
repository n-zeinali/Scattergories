class ScoreCalculator
  def initialize(room)
    @room = room
  end

  def call
    valid, invalid = @room.answers.partition { |a| a.valid_word?(@room.letter) }

    invalid.each { |answer| answer.update(score: 0) }

    valid.group_by { |a| [a.category, a.word.downcase] }.each do |_key, group|
      points = group.size == 1 ? 10 : 5
      group.each { |answer| answer.update(score: points) }
    end
  end
end