require "rails_helper"

RSpec.describe "Tasks", type: :system do
  let(:task) { create(:task) }

  before do
    driven_by(:selenium_chrome_headless, options: {
      args: %w[--no-sandbox --disable-dev-shm-usage --disable-gpu --remote-debugging-port=9222]
    })
  end

  describe "Task management" do
    it "creates a new task" do
      visit tasks_path

      click_link "Добавить задачу"

      fill_in "Заголовок", with: "New Test Task"
      fill_in "Описание", with: "This is a test task description"
      click_button "Создать задачу"

      expect(page).to have_content("Задача успешно создана.")
      expect(page).to have_content("New Test Task")
      expect(page).to have_content("This is a test task description")
    end

    it "shows validation errors for invalid task" do
      visit new_task_path

      click_button "Создать задачу"

      expect(page).to have_content("Обнаружены ошибки:")
      expect(page).to have_content("Title can't be blank")
      expect(page).to have_content("Description can't be blank")
    end

    it "edits an existing task" do
      task = create(:task)
      visit tasks_path

      click_link "Редактировать"

      fill_in "Заголовок", with: "Updated Task Title"
      fill_in "Описание", with: "Updated task description"
      click_button "Обновить задачу"

      expect(page).to have_content("Задача успешно обновлена.")
      expect(page).to have_content("Updated Task Title")
      expect(page).to have_content("Updated task description")
    end

    it "shows delete confirmation and deletes a task" do
      task = create(:task)
      visit tasks_path

      # Check that the task exists
      expect(page).to have_content(task.title)

      click_link "Удалить"

      # Handle JavaScript confirmation dialog if present
      begin
        page.driver.browser.switch_to.alert.accept
      rescue Selenium::WebDriver::Error::NoSuchAlertError
        # Alert not present, continue
      end

      # Wait for redirect and check success message
      expect(page).to have_current_path(tasks_path)
      expect(page).to have_content("Задача успешно удалена.")
      expect(page).not_to have_content(task.title)
    end

    it "deletes a task from show page" do
      task = create(:task)
      visit task_path(task)

      # Check that we're on the show page
      expect(page).to have_content("Детали задачи")
      expect(page).to have_content(task.title)

      click_link "Удалить задачу"

      # Handle JavaScript confirmation dialog if present
      begin
        page.driver.browser.switch_to.alert.accept
      rescue Selenium::WebDriver::Error::NoSuchAlertError
        # Alert not present, continue
      end

      # Wait for redirect and check success message
      expect(page).to have_current_path(tasks_path)
      expect(page).to have_content("Задача успешно удалена.")
      expect(page).not_to have_content(task.title)
    end

    it "toggles task completion status via form" do
      task = create(:task)
      visit tasks_path

      # Find the toggle form and submit it
      within "form[action*='toggle']" do
        find("input[type='checkbox']").click
      end

      # The form should auto-submit on checkbox change
      expect(page).to have_content("Статус задачи изменен.")
    end

    it "shows task details" do
      task = create(:task)
      visit tasks_path

      click_link "Просмотр"

      expect(page).to have_content(task.title)
      expect(page).to have_content(task.description)
      expect(page).to have_content("Детали задачи")
    end
  end

  describe "Task list" do
    it "displays all tasks" do
      task1 = create(:task, title: "First Task")
      task2 = create(:task, title: "Second Task")

      visit tasks_path

      expect(page).to have_content("First Task")
      expect(page).to have_content("Second Task")
    end

    it "shows empty state when no tasks" do
      visit tasks_path

      expect(page).to have_content("Нет задач")
      expect(page).to have_content("Создайте свою первую задачу, чтобы начать работу")
    end

    it "displays task creation date" do
      task = create(:task, created_at: Time.current)
      visit tasks_path

      expect(page).to have_content("Создано:")
      expect(page).to have_content(Time.current.strftime("%d.%m.%Y %H:%M"))
    end

    it "shows completed status badge" do
      completed_task = create(:task, :completed)
      visit tasks_path

      expect(page).to have_content("Выполнено")
      expect(page).to have_css(".bg-green-100")
    end
  end

  describe "Navigation" do
    it "navigates between pages" do
      task = create(:task)

      # From index to show
      visit tasks_path
      click_link "Просмотр"
      expect(page).to have_content("Детали задачи")

      # From show to edit
      click_link "Редактировать"
      expect(page).to have_content("Редактировать задачу")

      # From edit back to index
      click_link "Отмена"
      expect(page).to have_content("Мои задачи")
    end
  end

  describe "Form interactions" do
    it "handles form submission with valid data" do
      visit new_task_path

      fill_in "Заголовок", with: "Valid Task"
      fill_in "Описание", with: "Valid description"
      click_button "Создать задачу"

      expect(page).to have_content("Задача успешно создана.")
    end

    it "handles form submission with invalid data" do
      visit new_task_path

      fill_in "Заголовок", with: ""
      fill_in "Описание", with: ""
      click_button "Создать задачу"

      expect(page).to have_content("Обнаружены ошибки:")
    end

    it "cancels form submission" do
      visit new_task_path
      click_link "Отмена"

      expect(page).to have_content("Мои задачи")
    end
  end

  describe "Responsive design" do
    it "displays correctly on different screen sizes" do
      visit tasks_path

      # Test that the layout is responsive
      expect(page).to have_css(".container")
      expect(page).to have_css(".max-w-4xl")
    end
  end
end
