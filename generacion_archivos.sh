#!/bin/bash
set -e
mkdir -p src test .github/workflows
touch src/__init__.py
touch test/__init__.py
cat > requirements.txt <<'EOF'
pytest
ruff
EOF
cat > .gitignore <<'EOF'
__pycache__/
*.py[cod]
.venv/
.pytest_cache/
.ruff_cache/
EOF
cat > .github/copilot-instructions.md <<'EOF'
# Directrices de Revisión de Código
1. **Idioma:** Responde únicamente en **español**.
2. **Coincidencia Código vs. Tests:** Verifica que las excepciones en
`src/calculator.py` coincidan con el patrón esperado en `test/test_calculator.py`.
3. **Diagnóstico:** Indica la línea exacta del fallo y la razón por la que detiene el
pipeline.
4. **Solución:** Aporta el bloque de código corregido.
EOF
cat > src/calculator.py <<'EOF'
"""Basic calculator operations."""
def add(a: float, b: float) -> float:
  return a + b
def subtract(a: float, b: float) -> float:
  return a - b
def multiply(a: float, b: float) -> float:
  return a * b
def divide(a: float, b: float) -> float:
if b == 0:
  raise ValueError("Division by zero")
  return a / b
EOF
cat > test/test_calculator.py <<'EOF'
"""Tests for calculator module."""
import pytest
from src.calculator import add, divide, multiply, subtract
def test_add_two_numbers():
  assert add(2, 3) == 5
def test_subtract_two_numbers():
  assert subtract(5, 3) == 2
def test_multiply_two_numbers():
  assert multiply(4, 3) == 12
def test_divide_two_numbers():
  assert divide(10, 2) == 5
def test_division_by_zero():
  with pytest.raises(ValueError, match="Division by zero"):
  divide(10, 0)
EOF
cat > Jenkinsfile <<'EOF'
pipeline {
  agent any
  stages {
  stage('Checkout') {
  steps {
  echo 'Código obtenido desde GitHub'
  }
  }
  stage('Environment') {
  steps {
  sh '''
  python3 --version
  python3 -m venv .venv
  .venv/bin/python -m pip install --upgrade pip
.venv/bin/pip install -r requirements.txt
  '''
  }
  }
  stage('Lint') {
  steps {
  sh '.venv/bin/ruff check .'
  }
  }
  stage('Tests') {
  steps {
  sh '.venv/bin/pytest'
  }
  }
  }
  post {
  always {
  echo 'Pipeline finalizado'
  }
  failure {
  echo 'CI ERROR: revisar los logs del pipeline'
  }
  }
}
EOF
echo "Estructura del proyecto creada correctamente."
