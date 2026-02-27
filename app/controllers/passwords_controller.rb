class PasswordsController < ApplicationController
  before_action :require_login

  def edit; end

  def update
    unless current_user.authenticate(params[:current_password])
      flash.now[:alert] = "Senha atual incorreta."
      return render :edit, status: :unprocessable_entity
    end

    if current_user.update(password: params[:password], password_confirmation: params[:password_confirmation])
      redirect_to account_path, notice: "Senha alterada com sucesso!"
    else
      flash.now[:alert] = current_user.errors.full_messages.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end
end
