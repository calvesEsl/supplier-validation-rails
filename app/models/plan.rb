# Plano de assinatura (Basic, Pro, Enterprise).
# RN-01: define limites, uso e multiusuário.
# RF-03: planos Basic/Pro/Enterprise e controle de assinatura.
class Plan < ApplicationRecord
  has_many :users

  attr_accessor :id, :type, :usage, :value, :supplier_limit, :allow_multi_user

  def initialize(id: nil, type:, usage: 0, value: 0.0, supplier_limit: nil, allow_multi_user: false)
    @id = id
    @type = type
    @usage = usage
    @value = value
    @supplier_limit = supplier_limit
    @allow_multi_user = allow_multi_user
  end
end
