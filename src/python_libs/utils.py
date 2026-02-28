def add_numbers(a, b):
    return int(a) + int(b)

def is_adult(age):
    try:
        return int(age) >= 18
    except ValueError:
        return False