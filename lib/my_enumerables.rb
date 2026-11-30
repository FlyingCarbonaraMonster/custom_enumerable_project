module Enumerable
  # Your code goes here
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?

    index = 0
    self.my_each do |elem|
      yield(elem, index)
      index += 1
    end
  end

  def my_select
    return to_enum(:my_select) unless block_given?

    selected = []
    self.my_each do |elem|
      selected << elem if yield(elem)
    end
    selected
  end

  def my_all?(*args)
    self.my_each do |elem|
      if !args.empty?
        return false unless args[0] === elem
      elsif block_given?
        return false if !yield(elem)
      else  
        return false unless elem
      end
    end
    true
  end

  def my_none?(*args)
    self.my_each do |elem|
      if !args.empty?
        return false if args[0] === elem
      elsif block_given?
        return false if yield(elem)
      else
        return false if elem
      end
    end
    true
  end

  def my_any?(*args)
    self.my_each do |elem|
      if !args.empty?
        return true if args[0] === elem
      elsif block_given?
        return true if yield(elem)
      else
        return true if elem
      end
    end
    false
  end

  def my_count(*args)
    counter = 0
    self.my_each do |elem|
      if !args.empty?
        counter += 1 if args[0] == elem
      elsif block_given?
        counter += 1 if yield(elem)
      else
        counter += 1
      end
    end
    counter
  end

  def my_map
    return to_enum(:my_map) unless block_given?

    result = []
    self.my_each do |elem|
      result << yield(elem)
    end
    result
  end

  def my_inject(*args)
    acc = 0
    starting_index = 0
    symbol = 0
    if block_given?
      if args.empty?
        acc = self[0]
        starting_index = 1
      elsif args.length == 1
        acc = args[0]
      end
    else
      if args.length == 1
        symbol = args[0]
        acc = self[0]
        starting_index = 1
      elsif args.length == 2
        acc = args[0]
        symbol = args[1]
      end
    end
    self.my_each_with_index do |elem, index|
      next if index < starting_index

      if block_given?
        acc = yield(acc, elem)
      else
        acc = acc.send(symbol, elem)
      end
    end
    acc
  end
end

# You will first have to define my_each
# on the Array class. Methods defined in
# your enumerable module will have access
# to this method
class Array
  # Define my_each here
  def my_each
    return to_enum(:my_each) unless block_given?

    counter = 0
    while counter < self.length
      yield(self[counter])
      counter += 1
    end
    self
  end
end
