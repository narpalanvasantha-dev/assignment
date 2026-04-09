# Remove Duplicates: Remove all duplicate characters from a string using a loop

def remove_duplicates(s):
    """
    Remove all duplicate characters from a string using a loop.
    Keeps the first occurrence of each character.
    Example: "aabbcc" -> "abc"
    """
    result = ""
    
    for char in s:
        if char not in result:
            result += char
    
    return result


# Test cases
if __name__ == "__main__":
    # Test 1
    string1 = "aabbcc"
    result1 = remove_duplicates(string1)
    print(f"Input: \"{string1}\"")
    print(f"Output: \"{result1}\"")
    print()
    
    # Test 2
    string2 = "programming"
    result2 = remove_duplicates(string2)
    print(f"Input: \"{string2}\"")
    print(f"Output: \"{result2}\"")
    print()
    
    # Test 3
    string3 = "hello"
    result3 = remove_duplicates(string3)
    print(f"Input: \"{string3}\"")
    print(f"Output: \"{result3}\"")
    print()
    
    # Test 4
    string4 = "mississippi"
    result4 = remove_duplicates(string4)
    print(f"Input: \"{string4}\"")
    print(f"Output: \"{result4}\"")
