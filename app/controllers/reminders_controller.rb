class RemindersController < ApplicationController
  before_action :require_login
  before_action :set_reminder, only: [ :edit, :update, :destroy, :complete ]

  def index
    @reminder = Reminder.new
    @upcoming = current_user.reminders.where(completed_at: nil).order(due_at: :asc)
    @done = current_user.reminders.where.not(completed_at: nil).order(completed_at: :desc).limit(20)
  end

  def create
    @reminder = current_user.reminders.new(reminder_params)
    if @reminder.save
      redirect_to reminders_path, notice: "Lembrete criado!"
    else
      redirect_to reminders_path, alert: @reminder.errors.full_messages.join(", ")
    end
  end

  def edit
  end

  def update
    if @reminder.update(reminder_params)
      redirect_to reminders_path, notice: "Lembrete atualizado!"
    else
      flash.now[:alert] = @reminder.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @reminder.destroy
    redirect_to reminders_path, notice: "Lembrete removido."
  end

  def complete
    @reminder.update!(completed_at: Time.current)
    redirect_to reminders_path, notice: "Lembrete concluído!"
  end

  private

  def set_reminder
    @reminder = current_user.reminders.find(params[:id])
  end

  def reminder_params
    params.require(:reminder).permit(:title, :due_at, :notes, :priority)
  end
end
