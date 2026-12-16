#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3 puuttuu."
  echo "Asenna Python 3 järjestelmäsi paketinhallinnalla."
  exit 1
fi

if ! command -v tar >/dev/null 2>&1; then
  echo "tar puuttuu."
  exit 1
fi

if ! command -v objdump >/dev/null 2>&1; then
  echo "objdump puuttuu. Asenna binutils järjestelmäsi paketinhallinnalla."
  exit 1
fi

rm -rf build/linux dist/linux .venv-build-linux
python3 -m venv .venv-build-linux
source .venv-build-linux/bin/activate

python -m pip install --upgrade pip
python -m pip install -r requirements.txt

python -m PyInstaller --noconfirm --clean \
  --workpath build/linux \
  --distpath dist/linux \
  ClockifyRaportti-linux.spec

chmod +x dist/linux/ClockifyRaportti/ClockifyRaportti
tar -C dist/linux -czf dist/ClockifyRaportti-linux-x86_64.tar.gz ClockifyRaportti

rm -rf build/linux dist/linux .venv-build-linux

echo ""
echo "Valmis!"
echo "Linux-paketti: dist/ClockifyRaportti-linux-x86_64.tar.gz"
