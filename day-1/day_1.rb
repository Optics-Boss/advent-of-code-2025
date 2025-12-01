path = File.join(__dir__, 'input_1_a.txt')
file = File.open(path, 'r+')

dial = 50
password = 0

file.each_line do |line|
  left_or_rights = line[0]
  number_steps = line[1...]

  if left_or_rights == 'R'
    dial += Integer(number_steps)
    if dial > 99
      dial %= 100
    end
  else
    dial -= Integer(number_steps)
    if dial.negative?
      dial %= 100
    end
  end

  puts 'dial ' + String(dial)

  if dial == 0 
    password += 1
  end
end

file.close

puts password
