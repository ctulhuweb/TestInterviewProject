# Запуск тестов

## Предварительные требования

Убедитесь, что у вас установлены все зависимости:

```bash
bundle install
```

## Создание тестовой базы данных

```bash
# Создание тестовой БД
rails db:create RAILS_ENV=test

# Выполнение миграций для тестовой БД
rails db:migrate RAILS_ENV=test
```

## Запуск тестов

### Все тесты
```bash
bundle exec rspec
```

### Конкретные типы тестов
```bash
# Только тесты модели
bundle exec rspec spec/models/

# Только тесты контроллера
bundle exec rspec spec/controllers/

# Только системные тесты
bundle exec rspec spec/system/

# Только тесты маршрутов
bundle exec rspec spec/routing/
```

### Конкретные файлы
```bash
# Тесты модели Task
bundle exec rspec spec/models/task_spec.rb

# Тесты контроллера TasksController
bundle exec rspec spec/controllers/tasks_controller_spec.rb

# Системные тесты (с JavaScript)
bundle exec rspec spec/system/tasks_spec.rb

# Простые системные тесты (без JavaScript)
bundle exec rspec spec/system/tasks_spec_simple.rb

# Системные тесты для Codespaces (без JavaScript)
bundle exec rspec spec/system/tasks_spec_codespaces.rb
```

### Полезные опции
```bash
# Подробный вывод
bundle exec rspec --format documentation

# Быстрый вывод
bundle exec rspec --format progress

# Случайный порядок тестов
bundle exec rspec --order random

# Запуск только упавших тестов
bundle exec rspec --only-failures

# Остановка при первой ошибке
bundle exec rspec --fail-fast
```

## Что тестируется

### ✅ Модель Task
- Валидации (title и description обязательны)
- Scope'ы (completed, pending, ordered_by_created)
- Метод toggle_completion!
- Фабрики для различных состояний

### ✅ Контроллер TasksController
- GET #index - список задач
- GET #show - просмотр задачи
- GET #new - форма создания
- GET #edit - форма редактирования
- POST #create - создание задачи
- PUT #update - обновление задачи
- DELETE #destroy - удаление задачи
- PATCH #toggle - переключение статуса

### ✅ Системные тесты
- Создание задач через UI
- Редактирование задач
- Удаление задач
- Переключение статуса
- Валидация форм
- Навигация между страницами

**Три типа системных тестов:**
- `spec/system/tasks_spec.rb` - с JavaScript (Selenium)
- `spec/system/tasks_spec_simple.rb` - без JavaScript (Rack Test)
- `spec/system/tasks_spec_codespaces.rb` - для Codespaces (Rack Test)

### ✅ Маршруты
- Все REST маршруты
- Именованные маршруты
- Корневой маршрут

## Возможные проблемы

### Ошибка с assigns
Если вы видите ошибку:
```
NoMethodError: assigns has been extracted to a gem
```

Это означает, что нужно добавить гем `rails-controller-testing` в Gemfile (уже добавлен).

### Ошибка с базой данных
Если тесты не могут подключиться к БД:
```bash
rails db:create RAILS_ENV=test
rails db:migrate RAILS_ENV=test
```

### Ошибка с Selenium
Если системные тесты не работают:
```bash
# Установка ChromeDriver (macOS)
brew install chromedriver

# Или использование другого драйвера
# В spec/system/tasks_spec.rb измените:
# driven_by(:selenium_chrome_headless)
# на:
# driven_by(:rack_test)
```

### Ошибка в Codespaces
Если в Codespaces возникает ошибка:
```
Selenium::WebDriver::Error::SessionNotCreatedError:
  session not created: probably user data directory is already in use
```

Используйте специальные тесты для Codespaces:
```bash
bundle exec rspec spec/system/tasks_spec_codespaces.rb
```

## Отладка тестов

### Просмотр логов
```bash
bundle exec rspec --format documentation --backtrace
```

### Запуск одного теста
```bash
bundle exec rspec spec/models/task_spec.rb:15
```

### Отладка в тестах
```ruby
it "debugs the test" do
  task = create(:task)
  puts "Task: #{task.inspect}"  # Временный вывод
  # ваш тест
end
```

## Ожидаемые результаты

При успешном запуске всех тестов вы должны увидеть:

```
Task
  validations
    should require title to be present
    should require description to be present
  scopes
    .completed
      returns only completed tasks
    .pending
      returns only pending tasks
    .ordered_by_created
      returns tasks ordered by created_at desc
  #toggle_completion!
    when task is pending
      marks task as completed
    when task is completed
      marks task as pending
  factory
    has a valid factory
    has a valid completed factory
    has a valid factory with long title
    has a valid factory with short description
    has a valid factory with long description
  database constraints
    requires title to be present
    requires description to be present

TasksController
  GET #index
    returns a successful response
    loads tasks for the view
    orders tasks by created_at desc
  GET #show
    returns a successful response
    loads the requested task
  GET #new
    returns a successful response
    initializes a new task
  GET #edit
    returns a successful response
    loads the requested task for editing
  POST #create
    with valid parameters
      creates a new Task
      redirects to the tasks list
      sets a success notice
    with invalid parameters
      does not create a new Task
      re-renders the 'new' template
      returns unprocessable_entity status
  PUT #update
    with valid parameters
      updates the requested task
      redirects to the tasks list
      sets a success notice
    with invalid parameters
      re-renders the 'edit' template
      returns unprocessable_entity status
  DELETE #destroy
    destroys the requested task
    redirects to the tasks list
    sets a success notice
  PATCH #toggle
    when task is pending
      marks task as completed
      redirects to the tasks list
      sets a success notice
    when task is completed
      marks task as pending
      redirects to the tasks list
      sets a success notice

Tasks
  Task management
    creates a new task
    shows validation errors for invalid task
    edits an existing task
    shows delete confirmation and deletes a task
    toggles task completion status via form
    shows task details
  Task list
    displays all tasks
    shows empty state when no tasks
    displays task creation date
    shows completed status badge
  Navigation
    navigates between pages
  Form interactions
    handles form submission with valid data
    handles form submission with invalid data
    cancels form submission
  Responsive design
    displays correctly on different screen sizes

Tasks routing
  routes
    routes to #index
    routes to #new
    routes to #show
    routes to #edit
    routes to #create
    routes to #update via PUT
    routes to #update via PATCH
    routes to #destroy
    routes to #toggle
  named routes
    generates tasks_path
    generates new_task_path
    generates task_path
    generates edit_task_path
    generates toggle_task_path
  root route
    routes root to tasks#index

Finished in X.XX seconds
XX examples, 0 failures
```

## Добавление новых тестов

При добавлении новых функций рекомендуется:

1. **Сначала написать тест** (TDD подход)
2. **Добавить фабрики** для новых моделей
3. **Тестировать контроллеры** для новых действий
4. **Добавить системные тесты** для UI
5. **Обновить существующие тесты** при изменении логики

## Полезные команды

```bash
# Проверка синтаксиса
bundle exec rspec --dry-run

# Быстрый запуск
bundle exec rspec --fail-fast

# Параллельный запуск (если установлен parallel_tests)
bundle exec parallel_rspec spec/
```

## Заключение

Тесты обеспечивают надежность кода и помогают при рефакторинге. Используйте их как документацию к функциональности и как защиту от регрессий.