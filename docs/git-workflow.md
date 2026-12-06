# Git Workflow та правила репозиторію

## 1. Semantic Commits

Формат: `<type>(<scope>): <short description>`

Основні типи:
- `feat`: нова функціональність або директорія студента
- `fix`: виправлення помилки
- `docs`: зміни в документації (`README.md`, `docs/`)
- `chore`: налаштування репозиторію (`.gitignore`, шаблони)
- `refactor`: рефакторинг коду/конфігурацій

Приклади:
```bash
git commit -m "chore(repo): initialize devops-course-2026 structure"
git commit -m "feat(student01): add student01 directory and README"
```

## 2. Гілки (Branches)

- `main` — захищена гілка. Прямий `git push origin main` заборонено правилами репозиторію.
- `feature/student01`, `feature/student02`, `feature/student03`, `feature/student04` — робочі гілки студентів.

## 3. Порядок виконання завдання студентом

```bash
# 1. Клонування
git clone <URL_РЕПОЗИТОРІЮ>
cd devops-course-2026

# 2. Створення гілки
git checkout -b feature/student01

# 3. Створення своєї директорії та README
mkdir -p students/student01
# (створити students/student01/README.md)

# 4. Коміт та push
git add students/student01/README.md
git commit -m "feat(student01): add student01 directory and README"
git push -u origin feature/student01
```

Далі на GitHub / GitLab:
1. Створити **Pull Request** з `feature/student01` у `main` (прив'язати Issue).
2. Інший студент переглядає зміни (**Files changed**) і робить **Approve** (Code Review).
3. Виконати **Merge** у `main`.
4. Створити тег і реліз (наприклад, `v0.1.0` -> `v0.2.0`).
