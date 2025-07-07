module ResidentsHelper
def tipo_badge_class(tipo)
  case tipo&.downcase
  when 'proprietario'
    'primary'
  when 'inquilino' 
    'info'
  when 'responsavel'
    'warning'
  when 'dependente'
    'secondary'
  else
    'light'
  end
end

def calculate_age(birth_date)
  return 0 unless birth_date
  
  now = Date.current
  age = now.year - birth_date.year
  age -= 1 if now < birth_date + age.years
  age
end
end
