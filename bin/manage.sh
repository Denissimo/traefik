#!/bin/bash
set -e

# Загрузить переменные из .env (простая версия, подходит для файлов без специальных символов)
# ---- Загрузка .env (корректно обрабатывает пробелы и кавычки) ----
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
PARENT_DIR="$(cd "$PROJECT_ROOT/.." && pwd)"
#cd "$SCRIPT_DIR"
echo -e "\n"

echo "Script: $SCRIPT_DIR"
echo "Project: $PROJECT_ROOT"
echo "Dirname: $dirname"
echo "Source: ${BASH_SOURCE}"
echo "Parent: ${PARENT_DIR}"s

echo -e "\n"

echo "Имя скрипта: $0"
echo "Первый аргумент: $1"
echo "Второй аргумент: $2"
echo "Все аргументы: $@"
echo "Количество аргументов: $#"
echo -e "\n"

dotenv="${PROJECT_ROOT}/.env"
echo "Dotenv: $dotenv"
echo -e "\n"

if [ -f $dotenv ]; then
    set -a
    source $dotenv
    set +a
else
      echo "No dotenv"
fi

#  docker compose up -d
project_number=$(echo "$PROJECTS" | wc -w)
echo -e "\n"
echo "Project number: $project_number"
echo -e "\n"

if [ $# -gt 0 ]; then
  command="docker compose $@"
  else
  command="docker compose up -d"
fi


if [ $project_number ]; then
  $command
  for project in $PROJECTS; do
    cd ..
    cd $project
    $command
  done
fi
echo -e "\n"
