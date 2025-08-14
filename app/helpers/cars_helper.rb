module CarsHelper
  def get_color_hex(color_name)
    colors = {
      'branco' => '#FFFFFF',
      'preto' => '#000000',
      'prata' => '#C0C0C0',
      'cinza' => '#808080',
      'vermelho' => '#FF0000',
      'azul' => '#0000FF',
      'verde' => '#008000',
      'amarelo' => '#FFFF00',
      'laranja' => '#FFA500',
      'marrom' => '#8B4513',
      'bege' => '#F5F5DC',
      'vinho' => '#722F37',
      'rosa' => '#FFC0CB',
      'roxo' => '#800080'
    }
    colors[color_name.to_s.downcase] || '#6c757d'
  end

  def text_color_for_background(color_name)
    dark_colors = ['preto', 'azul', 'verde', 'vermelho', 'marrom', 'vinho', 'roxo', 'cinza']
    dark_colors.include?(color_name.to_s.downcase) ? '#FFFFFF' : '#000000'
  end


  # Agrupa moradores por condomínio para uso em dropdowns
  def residents_grouped_by_building
    Resident.includes(:building)
            .order(:name)
            .group_by { |resident| resident.building.name }
            .transform_values do |residents|
              residents.map do |resident|
                {
                  id: resident.id,
                  name: resident.name,
                  apartment: resident.apartment,
                  building_id: resident.building_id
                }
              end
            end
  end

  # Retorna as marcas de carros mais comuns no Brasil
  def common_car_brands
    [
      'Volkswagen', 'Chevrolet', 'Fiat', 'Ford', 'Toyota', 
      'Honda', 'Hyundai', 'Nissan', 'Renault', 'Peugeot',
      'Citroën', 'Jeep', 'BMW', 'Mercedes-Benz', 'Audi',
      'Mitsubishi', 'Subaru', 'Suzuki', 'Kia', 'Volvo',
      'Land Rover', 'Porsche', 'Ferrari', 'Lamborghini'
    ]
  end

  # Retorna as cores de carros mais comuns
  def common_car_colors
    [
      'Branco', 'Preto', 'Prata', 'Cinza', 'Vermelho',
      'Azul', 'Bege', 'Dourado', 'Verde', 'Marrom',
      'Amarelo', 'Laranja', 'Rosa', 'Roxo', 'Vinho'
    ]
  end

  # Formata a placa do carro
  def format_plate(plate)
    return '' if plate.blank?
    
    clean_plate = plate.gsub(/[^A-Za-z0-9]/, '').upcase
    
    case clean_plate.length
    when 7
      if clean_plate.match?(/^[A-Z]{3}[0-9][A-Z][0-9]{2}$/)
        # Formato Mercosul: ABC1D23
        clean_plate
      else
        # Formato antigo: ABC1234 -> ABC-1234
        "#{clean_plate[0..2]}-#{clean_plate[3..6]}"
      end
    else
      clean_plate
    end
  end

  # Valida formato da placa
  def valid_plate_format?(plate)
    return false if plate.blank?
    
    clean_plate = plate.gsub(/[^A-Za-z0-9]/, '').upcase
    
    # Formato antigo: 3 letras + 4 números (ABC1234)
    antigo = clean_plate.match?(/^[A-Z]{3}[0-9]{4}$/)
    
    # Formato Mercosul: 3 letras + 1 número + 1 letra + 2 números (ABC1D23)
    mercosul = clean_plate.match?(/^[A-Z]{3}[0-9][A-Z][0-9]{2}$/)
    
    antigo || mercosul
  end

  # Retorna ícone baseado na marca do carro
  def brand_icon(brand)
    case brand&.downcase
    when 'volkswagen', 'vw'
      'fas fa-car'
    when 'bmw', 'mercedes-benz', 'audi', 'porsche'
      'fas fa-crown'
    when 'ferrari', 'lamborghini'
      'fas fa-trophy'
    when 'jeep', 'land rover'
      'fas fa-mountain'
    else
      'fas fa-car-side'
    end
  end

  # Retorna cor baseada no tipo de veículo
  def car_color_class(brand)
    case brand&.downcase
    when 'bmw', 'mercedes-benz', 'audi', 'porsche'
      'text-warning' # Dourado para carros de luxo
    when 'ferrari', 'lamborghini'
      'text-danger' # Vermelho para supercarros
    when 'jeep', 'land rover'
      'text-success' # Verde para SUVs
    else
      'text-primary' # Azul padrão
    end
  end



end
