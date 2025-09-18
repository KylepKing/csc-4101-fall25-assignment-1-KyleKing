class PhoneBook
    def initialize
      
      #store entries by name
      @name_ordered = {}

      #store them by number
      @number_ordered = {}

    end

    #method I added to make the valid number check easier
    #number must be in NNN-NNN-NNNN format and first digit of area code cannot be 0
    def valid_num?(num)
      !!(num =~ /^[1-9]\d{2}-|d{3}-\d{4}$/)
    end


    def add(name, number, is_listed)
        #wont add if name already there
        if @name_ordered.key?(name)
          return false
        end
        
        #will not add if number format is incorrect
          #learned what the unless conditional word did
        return false unless valid_num?(number)
        
        #if not already in list store number
        @number_ordered[number] ||= {listed_name: nil, names: [] }

        #if name already listed for this number then do not add
        if is_listed && @number_ordered[number][:listed_name]
          return false
        end

        #save entered name and its number and listed value
        @name_ordered[name] = { number: number, listed: is_listed }

        @number_ordered[number][:names] << name

        #if entry is listed then mark it
        @number_ordered[number][:listed_name] = name if is_listed

        return true
    end

    #lookup by name to get the number returned
    def lookup(name)
        entry = @name_ordered[name]
        return nil unless entry && entry[:listed]
        return entry[:number]
    end

    #lookup by number to get listed name
    def lookupByNum(number)

      nums = @number_ordered[number]
      return nil unless nums && nums[:listed_name]
      return nums[:listed_name]
    end

    #find all names with area code 
    def namesByAc(areacode)
      result = [] #stores matching names

      @name_ordered.each do |name, entry|
        if entry[:number].start_with?(areacode + "-")
          result << name 
        end
      end
      
      return result

    end

    
end
