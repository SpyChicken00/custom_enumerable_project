module Enumerable
  # Your code goes here
  def my_each_with_index

  end

  def my_select

  end

  def my_all?

  end

  def my_any?

  end

  def my_none?

  end

  def my_count
    #if no block just count the num of items
    #if given block then count based on that context
  end

  def my_map

  end

  def my_inject

  end
  
end

# You will first have to define my_each
# on the Array class. Methods defined in
# your enumerable module will have access
# to this method
class Array
  def my_each
    #self is the array each is called on 
    return self.to_enum unless block_given?

    self.size.times{|index| yield(self[index])}
    return self
  end
end
