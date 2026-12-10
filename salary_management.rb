# Problems Faced:
# 1. Forgot to wrap one section of the logic inside a `def ... end` method block inside the class.
# 2. Missed prefixing some variables with `@` (instance variable) in a few methods, making them local variables that could not be accessed across other methods.
# Solution:
# Wrapped each operation in a proper `def ... end` method and prefixed shared variables with `@`.

class SalaryManagement
  def input_amount
    puts "Client Amount"
    print "Enter client1 amount:"
    @amt1 = gets.chomp.to_i
    print "Enter client2 amount:"
    @amt2 = gets.chomp.to_i
    print "Enter client3 amount:"
    @amt3 = gets.chomp.to_i
    print "Enter client4 amount:"
    @amt4 = gets.chomp.to_i
  end

  def total_amt
    @total = @amt1 + @amt2 + @amt3 + @amt4
    puts "Total amount receieved #{@total}"
  end

  def Calculation
    @emp_sal = (@total) * (20.0 / 100)
    @ofc_exp = (@total) * (5.0 /100)
  end

  def Salary_distribution
    puts "Salary Distribution"
    for i in 1..5
      puts "emp #{i} gets:", (@emp_sal/5)
    end
  end

  def Profit
    @net_profit = @total - @emp_sal - @ofc_exp
    puts "profit is #{@net_profit}"
  end
end

sm = SalaryManagement.new
sm.input_amount
sm.total_amt
sm.Calculation
sm.Salary_distribution
sm.Profit
