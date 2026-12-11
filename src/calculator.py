"""Basic calculator operations and interactive command-line interface."""


def add(a: float, b: float) -> float:
  """Return the sum of two numbers."""
  return a + b


def subtract(a: float, b: float) -> float:
  """Return the result of subtracting b from a."""
  return a - b


def multiply(a: float, b: float) -> float:
  """Return the product of two numbers."""
  return a * b


def divide(a: float, b: float) -> float:
  """Return a divided by b, rejecting division by zero."""
  if b == 0:
    raise ValueError("Division by zero")
  return a / b


def power(a: float, b: float) -> float:
  """Return a raised to the power of b."""
  return a ** b


if __name__ == "__main__":
  # Ask the user which operation to perform.
  print("Operaciones: sumar, restar, multiplicar, dividir")
  operation = input("Introduce la operación: ").strip().lower()

  # Read and convert the two values entered by the user.
  first_number = float(input("Introduce el primer número: "))
  second_number = float(input("Introduce el segundo número: "))

  # Call the corresponding function and display the result.
  if operation == "sumar":
    result = add(first_number, second_number)
  elif operation == "restar":
    result = subtract(first_number, second_number)
  elif operation == "multiplicar":
    result = multiply(first_number, second_number)
  elif operation == "dividir":
    result = divide(first_number, second_number)
  else:
    raise ValueError("Operación no válida")

  print(f"Resultado: {result}")
