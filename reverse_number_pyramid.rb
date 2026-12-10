# Problem Faced:
# It was unclear how to progressively increase leading spaces on each row while printing the pyramid in reverse order.
# Solution:
# Used `(1..7).reverse_each` with `if i % 2 != 0` and `spaces = " " * ((7 - i) / 2)` so leading spaces increase as `i` decreases.

for i in (1..7).reverse_each
  if i % 2 != 0
    spaces = " " * ((7 - i) / 2)
    puts spaces + (1..i).to_a.join
  end
end
