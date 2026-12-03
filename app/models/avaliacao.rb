# Representa a avaliação feita por um estudante sobre uma refeição
# consumida no Restaurante Universitário (RU), contendo nota e comentário.
class Avaliacao < ApplicationRecord
  belongs_to :usuario
  belongs_to :acesso

  validates :nota, presence: true, inclusion: { in: 1..5 }
  validates :acesso_id, uniqueness: true
end
