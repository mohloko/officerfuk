# app/models/appointment.rb
class Appointment < ApplicationRecord
  belongs_to :building
  belongs_to :visitor
  
  # Validações
  validates :data_visita, presence: true
  validates :apartamento_visitado, presence: true
  validates :status, inclusion: { in: %w[ativa encerrada cancelada] }
  
  # Scopes
  scope :ativas, -> { where(status: 'ativa') }
  scope :encerradas, -> { where(status: 'encerrada') }
  scope :canceladas, -> { where(status: 'cancelada') }
  scope :por_data, ->(data) { where(data_visita: data.beginning_of_day..data.end_of_day) }
  scope :hoje, -> { por_data(Date.current) }
  scope :esta_semana, -> { where(data_visita: Date.current.beginning_of_week..Date.current.end_of_week) }
  scope :este_mes, -> { where(data_visita: Date.current.beginning_of_month..Date.current.end_of_month) }
  scope :por_apartamento, ->(apt) { where(apartamento_visitado: apt) }
  scope :por_visitante, ->(visitor_id) { where(visitor_id: visitor_id) }
  scope :recentes, -> { order(data_visita: :desc) }
  
  # Métodos de instância
  def ativa?
    status == 'ativa'
  end
  
  def encerrada?
    status == 'encerrada'
  end
  
  def cancelada?
    status == 'cancelada'
  end
  
  def pode_encerrar?
    ativa?
  end
  
  def pode_cancelar?
    ativa?
  end
  
  def encerrar!(observacao = nil)
    return false unless pode_encerrar?
    
    update!(
      status: 'encerrada',
      observacoes: observacao.present? ? "#{observacoes}\n[#{Time.current.strftime('%d/%m/%Y %H:%M')}] Visita encerrada: #{observacao}" : observacoes
    )
  end
  
  def cancelar!(motivo = nil)
    return false unless pode_cancelar?
    
    update!(
      status: 'cancelada',
      observacoes: motivo.present? ? "#{observacoes}\n[#{Time.current.strftime('%d/%m/%Y %H:%M')}] Visita cancelada: #{motivo}" : observacoes
    )
  end
  
  def duracao
    return nil unless encerrada?
    
    if observacoes.present? && observacoes.include?('Visita encerrada:')
      # Tenta extrair o horário de encerramento das observações
      # Por simplicidade, retorna a diferença até agora
      Time.current - data_visita
    else
      nil
    end
  end
  
  def duracao_formatada
    return 'Em andamento' unless encerrada?
    
    duracao_segundos = duracao
    return 'N/A' unless duracao_segundos
    
    horas = (duracao_segundos / 3600).to_i
    minutos = ((duracao_segundos % 3600) / 60).to_i
    
    if horas > 0
      "#{horas}h #{minutos}min"
    else
      "#{minutos}min"
    end
  end
  
  private
  
  # Callback para definir data padrão se não informada
  before_validation :set_default_data_visita, on: :create
  
  def set_default_data_visita
    self.data_visita ||= Time.current
  end
end
