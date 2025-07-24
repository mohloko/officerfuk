# app/models/visitor.rb
class Visitor < ApplicationRecord
  belongs_to :building
  
  # Active Storage para foto e documentos
  has_one_attached :foto
  has_many_attached :documentos
  #visitas
  has_many :appointments, dependent: :destroy
  
  # Validações
  validates :nome, presence: true, length: { minimum: 2, maximum: 100 }
  validates :apartamento, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :cpf, uniqueness: { scope: :building_id }, allow_blank: true
  validates :rg, uniqueness: { scope: :building_id }, allow_blank: true
  validates :tipo, inclusion: { in: %w[visitante prestador_servico entregador funcionario outro] }
  
  # Scopes
  scope :por_apartamento, ->(apt) { where(apartamento: apt) }
  scope :por_tipo, ->(tipo) { where(tipo: tipo) }
  scope :com_foto, -> { joins(:foto_attachment) }
  scope :com_documentos, -> { joins(:documentos_attachments) }


  # Novos métodos para visitas
  def ultima_visita
    appointments.order(data_visita: :desc).first
  end
  
  def total_visitas
    appointments.count
  end
  
  def visitas_este_mes
    appointments.este_mes.count
  end
  
  def tem_visita_ativa?
    appointments.ativas.exists?
  end
  
  def visita_ativa
    appointments.ativas.first
  end

  
  # Callbacks
  before_save :formatar_campos
  
  private
  
  def formatar_campos
    self.nome = nome&.titleize
    self.email = email&.downcase
    self.cpf = cpf&.gsub(/\D/, '') if cpf.present?
    self.rg = rg&.gsub(/\D/, '') if rg.present?
  end
end
