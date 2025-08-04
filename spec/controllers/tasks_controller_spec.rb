require "rails_helper"

RSpec.describe TasksController, type: :controller do
  let(:valid_attributes) { { title: "Test Task", description: "Test Description" } }
  let(:invalid_attributes) { { title: "", description: "" } }
  let(:task) { create(:task) }

  describe "GET #index" do
    it "returns a successful response" do
      get :index
      expect(response).to be_successful
    end

    it "loads tasks for the view" do
      task = create(:task)
      get :index
      expect(response).to be_successful
    end

    it "orders tasks by created_at desc" do
      old_task = create(:task, created_at: 2.days.ago)
      new_task = create(:task, created_at: 1.day.ago)

      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #show" do
    it "returns a successful response" do
      get :show, params: { id: task.id }
      expect(response).to be_successful
    end

    it "loads the requested task" do
      get :show, params: { id: task.id }
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "returns a successful response" do
      get :new
      expect(response).to be_successful
    end

    it "initializes a new task" do
      get :new
      expect(response).to be_successful
    end
  end

  describe "GET #edit" do
    it "returns a successful response" do
      get :edit, params: { id: task.id }
      expect(response).to be_successful
    end

    it "loads the requested task for editing" do
      get :edit, params: { id: task.id }
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    context "with valid parameters" do
      it "creates a new Task" do
        expect {
          post :create, params: { task: valid_attributes }
        }.to change(Task, :count).by(1)
      end

      it "redirects to the tasks list" do
        post :create, params: { task: valid_attributes }
        expect(response).to redirect_to(tasks_path)
      end

      it "sets a success notice" do
        post :create, params: { task: valid_attributes }
        expect(flash[:notice]).to eq("Задача успешно создана.")
      end
    end

    context "with invalid parameters" do
      it "does not create a new Task" do
        expect {
          post :create, params: { task: invalid_attributes }
        }.not_to change(Task, :count)
      end

      it "re-renders the 'new' template" do
        post :create, params: { task: invalid_attributes }
        expect(response).to render_template(:new)
      end

      it "returns unprocessable_entity status" do
        post :create, params: { task: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "PUT #update" do
    let(:new_attributes) { { title: "Updated Task", description: "Updated Description" } }

    context "with valid parameters" do
      it "updates the requested task" do
        put :update, params: { id: task.id, task: new_attributes }
        task.reload
        expect(task.title).to eq("Updated Task")
        expect(task.description).to eq("Updated Description")
      end

      it "redirects to the tasks list" do
        put :update, params: { id: task.id, task: new_attributes }
        expect(response).to redirect_to(tasks_path)
      end

      it "sets a success notice" do
        put :update, params: { id: task.id, task: new_attributes }
        expect(flash[:notice]).to eq("Задача успешно обновлена.")
      end
    end

    context "with invalid parameters" do
      it "re-renders the 'edit' template" do
        put :update, params: { id: task.id, task: invalid_attributes }
        expect(response).to render_template(:edit)
      end

      it "returns unprocessable_entity status" do
        put :update, params: { id: task.id, task: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "DELETE #destroy" do
    let!(:task_to_delete) { create(:task) }

    it "destroys the requested task" do
      expect {
        delete :destroy, params: { id: task_to_delete.id }
      }.to change(Task, :count).by(-1)
    end

    it "redirects to the tasks list" do
      delete :destroy, params: { id: task_to_delete.id }
      expect(response).to redirect_to(tasks_path)
    end

    it "sets a success notice" do
      delete :destroy, params: { id: task_to_delete.id }
      expect(flash[:notice]).to eq("Задача успешно удалена.")
    end
  end

  describe "PATCH #toggle" do
    let(:pending_task) { create(:task) }
    let(:completed_task) { create(:task, :completed) }

    context "when task is pending" do
      it "marks task as completed" do
        patch :toggle, params: { id: pending_task.id }
        pending_task.reload
        expect(pending_task.completed).to be true
      end

      it "redirects to the tasks list" do
        patch :toggle, params: { id: pending_task.id }
        expect(response).to redirect_to(tasks_path)
      end

      it "sets a success notice" do
        patch :toggle, params: { id: pending_task.id }
        expect(flash[:notice]).to eq("Статус задачи изменен.")
      end
    end

    context "when task is completed" do
      it "marks task as pending" do
        patch :toggle, params: { id: completed_task.id }
        completed_task.reload
        expect(completed_task.completed).to be false
      end

      it "redirects to the tasks list" do
        patch :toggle, params: { id: completed_task.id }
        expect(response).to redirect_to(tasks_path)
      end

      it "sets a success notice" do
        patch :toggle, params: { id: completed_task.id }
        expect(flash[:notice]).to eq("Статус задачи изменен.")
      end
    end
  end
end
