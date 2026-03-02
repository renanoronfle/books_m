class BaseProcessor
  def self.process(args)
    new(args).process
  end

  def initialize(args)
    @args = args
  end

  def process
    raise NotImplementedError, "#{self.class} must implement #process"
  end
end