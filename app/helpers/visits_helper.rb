# app/helpers/visits_helper.rb
module VisitsHelper
  def status_badge_class(status)
    case status
    when 'ativa'
      'bg-success'
    when 'encerrada'
      'bg-secondary'
    when 'cancelada'
      'bg-danger'
    else
      'bg-light'
    end
  end
  
  def status_icon(status)
    case status
    when 'ativa'
      'fas fa-circle'
    when 'encerrada'
      'fas fa-check'
    when 'cancelada'
      'fas fa-times'
    else
      'fas fa-question'
    end
  end
  
  def status_text(status)
    case status
    when 'ativa'
      'Ativa'
    when 'encerrada'
      'Encerrada'
    when 'cancelada'
      'Cancelada'
    else
      'Desconhecido'
    end
  end
  
  def duracao_em_palavras(duracao_segundos)
    return 'Em andamento' if duracao_segundos.nil?
    
    horas = (duracao_segundos / 3600).to_i
    minutos = ((duracao_segundos % 3600) / 60).to_i
    
    if horas > 0
      "#{horas}h #{minutos}min"
    else
      "#{minutos}min"
    end
  end
  
  def periodo_do_dia(data_hora)
    hora = data_hora.hour
    
    case hora
    when 6..11
      'Manhã'
    when 12..17
      'Tarde'
    when 18..23
      'Noite'
    else
      'Madrugada'
    end
  end
  
  def cor_por_periodo(data_hora)
    hora = data_hora.hour
    
    case hora
    when 6..11
      'warning'  # Amarelo para manhã
    when 12..17
      'primary'  # Azul para tarde
    when 18..23
      'info'     # Azul claro para noite
    else
      'dark'     # Escuro para madrugada
    end
  end
  
  # Opções para select de status
  def status_options_for_select(selected = nil)
    options = [
      ['Todos os Status', ''],
      ['Ativas', 'ativa'],
      ['Encerradas', 'encerrada'],
      ['Canceladas', 'cancelada']
    ]
    
    options_for_select(options, selected)
  end
  
  # Formata data para exibição
  def format_visit_date(data_hora)
    if data_hora.to_date == Date.current
      "Hoje às #{data_hora.strftime('%H:%M')}"
    elsif data_hora.to_date == Date.current - 1.day
      "Ontem às #{data_hora.strftime('%H:%M')}"
    elsif data_hora.to_date > Date.current - 7.days
      "#{I18n.l(data_hora, format: '%A')} às #{data_hora.strftime('%H:%M')}"
    else
      "#{data_hora.strftime('%d/%m/%Y às %H:%M')}"
    end
  end
  
  # Gera resumo da visita para notificações
  def visit_summary(visit)
    "#{visit.visitor.nome} visitou o apartamento #{visit.apartamento_visitado} em #{visit.building.name}"
  end
  
  # Verifica se uma visita está em horário comercial
  def horario_comercial?(data_hora)
    hora = data_hora.hour
    dia_semana = data_hora.wday
    
    # Segunda a sexta (1-5), das 8h às 18h
    dia_semana.between?(1, 5) && hora.between?(8, 18)
  end
  
  # Calcula estatísticas rápidas
  def visitas_stats_today(building)
    visitas_hoje = building.visits.hoje
    
    {
      total: visitas_hoje.count,
      ativas: visitas_hoje.ativas.count,
      encerradas: visitas_hoje.encerradas.count,
      canceladas: visitas_hoje.canceladas.count
    }
  end
end
