# DevOps Course 2026

Єдиний навчальний Git-репозиторій для практичних робіт курсу DevOps.

## Структура репозиторію

```text
devops-course-2026/
├── applications/
│   ├── app01/
│   ├── app02/
│   └── app03/
├── ansible/
│   ├── inventories/
│   ├── roles/
│   └── playbooks/
├── terraform/
│   ├── aws/
│   ├── modules/
│   └── environments/
├── kubernetes/
│   ├── namespaces/
│   ├── applications/
│   └── monitoring/
├── vault/
├── networking/
├── docs/
├── students/
├── .github/
├── .gitignore
└── README.md
```

## Командна модель

- Основна гілка: `main` (**захищена**, прямий `push` заборонено).
- Робочі гілки студентів:
  - `feature/student01`
  - `feature/student02`
  - `feature/student03`
  - `feature/student04`

## Правила роботи (Git Workflow)

1. Клонувати репозиторій (`git clone ...`).
2. Створити свою гілку від `main` (`git checkout -b feature/student01`).
3. Виконати зміни у своїй директорії (наприклад, `students/student01/README.md`).
4. Використовувати **Semantic Commits**:
   - `feat(student01): add student01 directory and README`
   - `docs(repo): update main README`
   - `chore(git): configure .gitignore`
   - `fix(terraform): resolve variable typo`
5. Зробити `push` своєї гілки у віддалений репозиторій.
6. Створити **Pull Request (PR)** у `main` та прив'язати відповідне **Issue**.
7. Інший студент проводить **Code Review** та залишає схвалення (`Approve`).
8. Виконати **Merge** PR у `main` (після проходження перевірок і review).
9. Для релізів використовувати **Tags / Releases** у форматі SemVer (наприклад, `v0.1.0`).
