
apt install neofetch -y && neofetch
apt-get install htop
#htop

curl -fsSL https://ollama.com/install.sh | sh

# Instalacja i serwer
apt update -qq
curl -fsSL https://ollama.com/install.sh | sh
nohup ollama serve > ollama.log 2>&1 &
sleep 10

# Pobierz model (zmień na swój)
ollama pull llama3

# Sprawdź zasoby
echo "=== GPU ==="
nvidia-smi

echo "=== CPU ==="
lscpu | grep -E "Model name|CPU\(s\)"

echo "=== RAM ==="
free -h

echo "=== Dysk ==="
df -h /content

echo "=== Modele ==="
ollama list

# Uruchom interaktywny terminal (skomentuj, jeśli nie chcesz automatycznie)
# ollama run llama3