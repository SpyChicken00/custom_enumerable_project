module Enumerable
  def my_each_with_index
    return to_enum(:my_each_with_index) unless block_given?  
    self.length.times{|idx| yield(self[idx], idx)}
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
    for elem in self
      return false unless yield(elem) 
    end
    true
  end

  def my_any?
    for elem in self
      return true if yield(elem) 
    end
    false
  end

  def my_none?
    for elem in self
      return false if yield(elem) 
    end
    true
  end

  def my_count
    #if no block just count the num of items
    return self.length unless block_given?

    #if given block then count based on that context
    count = 0
    for elem in self
      count += 1 if yield(elem)
    end

    count
  end

  def my_map
    return to_enum unless block_given?
    mapped = []
    for elem in self
      mapped << yield(elem)
    end
    mapped
  end

  def my_inject(initial = 0) #reduce something to a single value, recursion chain (a + b) + c...
    accum = initial
    for elem in self
      accum = yield(accum, elem)
    end
    accum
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
