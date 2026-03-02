class Books::DestroyProcessor < BaseProcessor
  def process
    Books::DeleteService.call(@args)
  end
end