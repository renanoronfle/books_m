# frozen_string_literal: true

class Reservations::CreateProcessor < BaseProcessor
  def process
    Reservations::CreateService.call(@args)
  end
end
