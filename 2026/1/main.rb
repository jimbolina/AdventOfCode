

lines = File.readlines("input.txt", chomp: true)
counts = Hash.new(0)

for num in lines
    counts[num] += 1
end

grouped = counts.each_with_object({}) { |(k, v), acc| (acc[v] ||= []) << k }
grouped = grouped.sort.reverse.to_h
flat_sort = grouped.values.flatten
total = flat_sort.first(3).map(&:to_i).reduce(:*)

puts total #138371296