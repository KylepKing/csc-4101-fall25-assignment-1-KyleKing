def fib(n)
  
  # Base cases if n = 0-2
  if n == 0
    return []
  elsif n == 1
    return [0]
  elsif n == 2
    return [0, 1]
  else

  #Using recursion for the rest as it makes the process easier and take less steps
  prevFib = fib(n-1)
  prevFib << prevFib[-1] + prevFib[-2]
  return prevFib
  end
  
end

def isPalindrome(n)

  #Check if number is single digit
  if n < 10
    return true
  else
    copy_input = n
    reverse = 0
    while n != 0
      
      reverse = (reverse*10) + (n%10)
      n /= 10
    end
    if reverse == copy_input
      return true
    else
      return false
    end
  end
end

def nthmax(n, a)
  sorted_a = a.sort.reverse
  return sorted_a[n]
end


def freq(s)
  string_hash = Hash.new(0)

  s.length.times do |i|
    string_hash[s[i]] += 1
  end  
  
  key, value = string_hash.max_by { |_, v| v } || ["",0]

  if value == 0
    return ""
  else
    return key
  end
end

def zipHash(arr1, arr2)
    
  if arr1.length != arr2.length
    return nil
  end
  
  hash = arr1.zip(arr2).to_h
  return hash
end

def hashToArray(hash)
  arr = hash.to_a
  return arr
end
