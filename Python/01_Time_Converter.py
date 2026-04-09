# Time Converter: Convert minutes to human readable format (X hrs Y minutes)

def convert_minutes(minutes):
    """
    Convert an integer number of minutes into human readable format.
    Example: 130 -> "2 hrs 10 minutes"
    """
    hours = minutes // 60
    remaining_minutes = minutes % 60
    
    return f"{hours} hrs {remaining_minutes} minutes"


# Test cases
if __name__ == "__main__":
    # Test 1
    minutes1 = 130
    result1 = convert_minutes(minutes1)
    print(f"{minutes1} becomes \"{result1}\"")
    
    # Test 2
    minutes2 = 110
    result2 = convert_minutes(minutes2)
    print(f"{minutes2} becomes \"{result2}\"")
    
    # Additional test cases
    minutes3 = 60
    result3 = convert_minutes(minutes3)
    print(f"{minutes3} becomes \"{result3}\"")
    
    minutes4 = 45
    result4 = convert_minutes(minutes4)
    print(f"{minutes4} becomes \"{result4}\"")
