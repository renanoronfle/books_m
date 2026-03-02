class Books::CreateProcessor < BaseProcessor
  def process
    Books::CreateService.call(@args)
  end
end