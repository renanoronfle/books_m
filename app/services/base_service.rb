class BaseService
  def self.call(model)
    new(model).call
  end

  def initialize(model)
    @model = model
  end

  def call
    raise NotImplementedError, "#{self.class} must implement #call"
  end
end