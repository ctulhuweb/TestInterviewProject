require "rails_helper"

RSpec.describe Task, type: :model do
  describe "validations" do
    subject { build(:task) }

    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:description) }
  end

  describe "scopes" do
    let!(:completed_task) { create(:task, :completed) }
    let!(:pending_task) { create(:task) }
    let!(:another_pending_task) { create(:task) }

    describe ".completed" do
      it "returns only completed tasks" do
        expect(Task.completed).to include(completed_task)
        expect(Task.completed).not_to include(pending_task)
        expect(Task.completed).not_to include(another_pending_task)
      end
    end

    describe ".pending" do
      it "returns only pending tasks" do
        expect(Task.pending).to include(pending_task)
        expect(Task.pending).to include(another_pending_task)
        expect(Task.pending).not_to include(completed_task)
      end
    end

    describe ".ordered_by_created" do
      it "returns tasks ordered by created_at desc" do
        tasks = Task.ordered_by_created
        expect(tasks.first.created_at).to be > tasks.last.created_at
      end
    end
  end

  describe "#toggle_completion!" do
    let(:task) { create(:task) }

    context "when task is pending" do
      it "marks task as completed" do
        expect { task.toggle_completion! }.to change { task.completed }.from(false).to(true)
      end
    end

    context "when task is completed" do
      let(:task) { create(:task, :completed) }

      it "marks task as pending" do
        expect { task.toggle_completion! }.to change { task.completed }.from(true).to(false)
      end
    end
  end

  describe "factory" do
    it "has a valid factory" do
      expect(build(:task)).to be_valid
    end

    it "has a valid completed factory" do
      expect(build(:task, :completed)).to be_valid
    end

    it "has a valid factory with long title" do
      expect(build(:task, :with_long_title)).to be_valid
    end

    it "has a valid factory with short description" do
      expect(build(:task, :with_short_description)).to be_valid
    end

    it "has a valid factory with long description" do
      expect(build(:task, :with_long_description)).to be_valid
    end
  end

  describe "database constraints" do
    it "requires title to be present" do
      task = build(:task, title: nil)
      expect(task).not_to be_valid
      expect(task.errors[:title]).to include("can't be blank")
    end

    it "requires description to be present" do
      task = build(:task, description: nil)
      expect(task).not_to be_valid
      expect(task.errors[:description]).to include("can't be blank")
    end
  end
end
