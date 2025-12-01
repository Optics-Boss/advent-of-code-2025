path = File.join(__dir__, 'example_1.txt')
file = File.open(path, 'r+')

dial = 50
password = 0

file.each_line do |line|
  left_or_rights = line[0]
  number_steps = line[1...]

  puts "#{number_steps}"

  if left_or_rights == 'R'
    dial += Integer(number_steps)
    if dial > 99
      no_of_zeros = (dial / 100).abs
      dial %= 100

      if no_of_zeros.positive?
        password += no_of_zeros
      end
    end
  else
    dial -= Integer(number_steps)
    if dial.negative?
      no_of_zeros = (dial / 100)
      dial %= 100

      if no_of_zeros.positive?
        password += no_of_zeros.abs.to_s
      end
    end
  end

  if dial == 0 
    password += 1
  end

  puts password
end

file.close

puts password
