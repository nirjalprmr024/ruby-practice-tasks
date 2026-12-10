# Problem Faced:
# I had trouble figuring out how to add the right number of leading spaces on each row to align the stars into a proper pyramid shape.
# Solution:
# Used odd numbers in `1..7` and calculated leading spaces with `spaces = " " * ((7 - i) / 2)` before printing the stars.

for i in 1..7
  if i % 2 != 0
    spaces = " " * ((7 - i) / 2)
    puts spaces + ("*" * i)
  end
end
