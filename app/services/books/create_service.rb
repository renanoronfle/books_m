class Books::CreateService < BaseService
	def call
		Book.create(@model)
	end
end