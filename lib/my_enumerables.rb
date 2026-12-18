module Enumerable
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?  
    self.size.times{|idx| yield(self[idx], idx)}
    return self
  end

  def my_select #select values that match given condition
    return to_enum() unless block_given?
    selected = []
    for elem in self
      selected << elem if yield(elem) #if match condition yield element
    end
    selected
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

    self.size.times{|elem| yield(self[elem])}
    return self
  end
end
