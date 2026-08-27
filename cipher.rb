# frozen_string_literal: true

def caesar_cipher(string, shift_factor)
  alphabet = ('a'..'z').to_a
  string.chars.map do |char|
    if alphabet.include?(char.downcase)
      shifted_index = (alphabet.index(char.downcase) + shift_factor) % 26
      new_char = alphabet[shifted_index]
      char == char.upcase ? new_char.upcase : new_char
    else
      char
    end
  end.join
end

puts caesar_cipher('What a string!', 5)
