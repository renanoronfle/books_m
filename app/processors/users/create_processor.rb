class Users::CreateProcessor < BaseProcessor
  def process
    Users::CreateService.call(@args)
  end
end