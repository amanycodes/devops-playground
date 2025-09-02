set -euo pipefail

echo "👋 Hello from inside the container!"
echo "User: $(whoami)"
echo "Workdir: $(pwd)"
echo "APP_ENV=${APP_ENV:-unset}"

mkdir -p /app/data
echo "$(date) - container says hi" >> /app/data/hello.log

while true; do
  echo "$(date) - still running..."
  sleep 5
done
