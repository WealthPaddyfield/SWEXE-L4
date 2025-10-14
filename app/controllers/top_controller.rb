require 'bcrypt'

class TopController < ApplicationController
  def main
    if session[:login_uid].present?
      render "main"
    else
      render "login"
    end
  end

  def login
    user = User.find_by(uid: params[:uid])

    unless user
      render "error", status: 422 and return
    end

    begin
      bcrypt_pass = BCrypt::Password.new(user.pass)
    rescue BCrypt::Errors::InvalidHash
      render "error", status: 422 and return
    end

    if bcrypt_pass == params[:pass]
      session[:login_uid] = user.uid
      redirect_to top_main_path
    else
      render "error", status: 422
    end
  end

  def logout
    session.delete(:login_uid)
    redirect_to top_main_path
  end
end