#!/bin/bash
# setup.sh - Creates valid Python package structure with tasks

set -e
ROOT_DIR=$(pwd)

# Create bokutlan.csv
touch "$ROOT_DIR/bokutlan.csv"

# Create main.py
cat > "$ROOT_DIR/main.py" << 'EOF'
from grunnprogrammering1 import oppgave1_1
from datastrukturer2 import oppgave2_1
from funksjoner3 import oppgave3_1
from filstruktur4 import oppgave4_1
from filanalyse5 import oppgave5_1

def main():
    print("Velkommen til Oppgave-systemet!")
    print("Kjører en oppgave fra hvert kapittel som eksempel:")
    oppgave1_1.main()
    oppgave2_1.main()
    oppgave3_1.main()
    oppgave4_1.main()
    oppgave5_1.main()

if __name__ == "__main__":
    main()
EOF

# Utility function to create package dirs
make_package() {
  DIR="$1"
  shift
  FILES=("$@")

  mkdir -p "$ROOT_DIR/$DIR"
  touch "$ROOT_DIR/$DIR/__init__.py"

  for FILE in "${FILES[@]}"; do
    FILEPATH="$ROOT_DIR/$DIR/$FILE.py"
    cat > "$FILEPATH" << EOF
def main():
    print("Running $FILE from package $DIR")
EOF
  done
}

# 1 Grunnprogrammering
make_package "grunnprogrammering1" oppgave1_1 oppgave1_2 oppgave1_3 oppgave1_4 oppgave1_5

# 2 Datastrukturer
make_package "datastrukturer2" oppgave2_1 oppgave2_2 oppgave2_3 oppgave2_4 oppgave2_5 oppgave2_6

# 3 Funksjoner
make_package "funksjoner3" oppgave3_1 oppgave3_2 oppgave3_3 oppgave3_4

# 4 Filstruktur
make_package "filstruktur4" oppgave4_1 oppgave4_2

# 5 Filanalyse
make_package "filanalyse5" oppgave5_1 oppgave5_2 oppgave5_3 oppgave5_4 oppgave5_5

echo "✅ File structure with valid package names and main.py created successfully."
