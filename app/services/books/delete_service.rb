# frozen_string_literal: true

class Books::DeleteService < BaseService
  def call
    Book.find(@model[:id]).destroy
  end
end
