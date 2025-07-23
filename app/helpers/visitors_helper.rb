# app/helpers/visitors_helper.rb
module VisitorsHelper
  def tipo_visitor_options
    [
      ['Visitante', 'visitante'],
      ['Prestador de Serviço', 'prestador_servico'],
      ['Entregador', 'entregador'],
      ['Funcionário', 'funcionario'],
      ['Outro', 'outro']
    ]
  end

  def format_cpf(cpf)
    return '-' if cpf.blank?
    # Remove non-digits and format
    clean_cpf = cpf.gsub(/\D/, '')
    return cpf if clean_cpf.length != 11
    clean_cpf.gsub(/(\d{3})(\d{3})(\d{3})(\d{2})/, '\1.\2.\3-\4')
  end

  def format_rg(rg)
    return '-' if rg.blank?
    # Remove non-digits
    clean_rg = rg.gsub(/\D/, '')
    case clean_rg.length
    when 9
      clean_rg.gsub(/(\d{2})(\d{3})(\d{3})(\d{1})/, '\1.\2.\3-\4')
    when 8
      clean_rg.gsub(/(\d{1})(\d{3})(\d{3})(\d{1})/, '\1.\2.\3-\4')
    else
      rg
    end
  end

  def calculate_age(birth_date)
    return 0 unless birth_date
    
    now = Date.current
    age = now.year - birth_date.year
    age -= 1 if now < birth_date + age.years
    age
  end

  def visitor_tipo_badge_class(tipo)
    case tipo&.downcase
    when 'visitante'
      'primary'
    when 'prestador_servico'
      'success'
    when 'entregador'
      'warning'
    when 'funcionario'
      'info'
    else
      'secondary'
    end
  end

  def visitor_tipo_icon(tipo)
    case tipo&.downcase
    when 'visitante'
      'fas fa-user-friends'
    when 'prestador_servico'
      'fas fa-tools'
    when 'entregador'
      'fas fa-truck'
    when 'funcionario'
      'fas fa-briefcase'
    else
      'fas fa-tag'
    end
  end

  def visitor_tipo_name(tipo)
    case tipo&.downcase
    when 'prestador_servico'
      'Prestador de Serviço'
    when 'entregador'
      'Entregador'
    when 'funcionario'
      'Funcionário'
    when 'visitante'
      'Visitante'
    else
      tipo&.titleize || 'Outro'
    end
  end

  def format_phone(phone)
    return '-' if phone.blank?
    # Remove non-digits
    clean_phone = phone.gsub(/\D/, '')
    case clean_phone.length
    when 11
      clean_phone.gsub(/(\d{2})(\d{5})(\d{4})/, '(\1) \2-\3')
    when 10
      clean_phone.gsub(/(\d{2})(\d{4})(\d{4})/, '(\1) \2-\3')
    else
      phone
    end
  end

  def file_icon_class(content_type)
    case content_type
    when /pdf/
      'fas fa-file-pdf text-danger'
    when /word|document/
      'fas fa-file-word text-primary'
    when /excel|sheet/
      'fas fa-file-excel text-success'
    when /image/
      'fas fa-file-image text-info'
    when /text/
      'fas fa-file-alt text-secondary'
    else
      'fas fa-file text-muted'
    end
  end

  def visitors_summary_stats(building)
    visitors = building.visitors
    {
      total: visitors.count,
      com_foto: visitors.joins(:foto_attachment).count,
      prestadores: visitors.where(tipo: 'prestador_servico').count,
      visitantes: visitors.where(tipo: 'visitante').count,
      entregadores: visitors.where(tipo: 'entregador').count,
      funcionarios: visitors.where(tipo: 'funcionario').count,
      com_documentos: visitors.joins(:documentos_attachments).distinct.count
    }
  end

  def visitor_status_color(visitor)
    # You can add logic here for different statuses
    # For example, if you add a status field later
    case visitor.tipo
    when 'visitante'
      'success'
    when 'prestador_servico'
      'primary'
    when 'entregador'
      'warning'
    when 'funcionario'
      'info'
    else
      'secondary'
    end
  end

  def visitors_by_apartment(building)
    building.visitors
            .group(:apartamento)
            .count
            .sort_by { |apt, _| apt.to_i }
  end

  def recent_visitors(building, limit = 5)
    building.visitors
            .order(created_at: :desc)
            .limit(limit)
  end

  def validate_cpf(cpf)
    return false if cpf.blank?
    
    # Remove non-digits
    clean_cpf = cpf.gsub(/\D/, '')
    return false if clean_cpf.length != 11
    return false if clean_cpf.match(/^(\d)\1{10}$/) # All same digits
    
    # Calculate verification digits
    def calculate_digit(cpf_digits, weights)
      sum = cpf_digits.zip(weights).map { |digit, weight| digit * weight }.sum
      remainder = sum % 11
      remainder < 2 ? 0 : 11 - remainder
    end
    
    digits = clean_cpf.chars.map(&:to_i)
    first_digit = calculate_digit(digits[0..8], (10..2).to_a)
    second_digit = calculate_digit(digits[0..9], (11..2).to_a)
    
    digits[9] == first_digit && digits[10] == second_digit
  end

  def visitor_search_placeholder
    "Buscar por nome, CPF, RG, apartamento..."
  end

  def export_visitors_to_csv(visitors)
    require 'csv'
    
    CSV.generate(headers: true) do |csv|
      csv << [
        'Nome',
        'Apartamento', 
        'Tipo',
        'Email',
        'Telefone 1',
        'Telefone 2',
        'CPF',
        'RG',
        'Data Nascimento',
        'Cadastrado em'
      ]
      
      visitors.each do |visitor|
        csv << [
          visitor.nome,
          visitor.apartamento,
          visitor_tipo_name(visitor.tipo),
          visitor.email,
          format_phone(visitor.telefone1),
          format_phone(visitor.telefone2),
          format_cpf(visitor.cpf),
          format_rg(visitor.rg),
          visitor.nascimento&.strftime('%d/%m/%Y'),
          visitor.created_at.strftime('%d/%m/%Y %H:%M')
        ]
      end
    end
  end
end
