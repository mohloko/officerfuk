class Building < ApplicationRecord
  has_many :residents
  has_many :contacts , dependent: :destroy
  has_many :orders , dependent: :destroy
  has_many :gates
  has_many :visitors, dependent: :destroy
  has_many :appointments, dependent: :destroy

  # Métodos para estatísticas de visitas
  def visitas_hoje
    visits.hoje.count
  end
  
  def visitas_ativas
    visits.ativas.count
  end
  
  def visitas_este_mes
    visits.este_mes.count
  end
  
  def visitantes_frequentes(limite = 10)
    appointments.joins(:visitor)
          .group('visitors.nome')
          .order('count_id desc')
          .limit(limite)
          .count('visits.id')
  end

end
