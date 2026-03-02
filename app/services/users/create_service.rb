class Users::CreateService < BaseService
  def call
    User.create(@model)
  end
end