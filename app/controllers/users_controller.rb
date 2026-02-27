class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.email = @user.email.to_s.downcase.strip
    if @user.save
      session[:user_id] = @user.id
      redirect_to login_path, notice: "Usuário criado com sucesso. Faça login para continuar."
    else
      flash.now[:alert] = "Erro ao criar usuário: " + @user.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
