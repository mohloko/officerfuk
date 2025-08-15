// app/javascript/controllers/tom_select_controller.js
import { Controller } from "@hotwired/stimulus"
import TomSelect from "tom-select"

export default class extends Controller {
  static targets = ["resident", "brand", "color"]
  
  connect() {
    console.log("Tom Select Controller conectado")
    
    // Aguardar um momento para garantir que o DOM está pronto
    setTimeout(() => {
      this.initializeSelects()
    }, 100)
  }
  
  disconnect() {
    // Limpar instâncias ao desconectar
    this.destroySelects()
  }
  
  initializeSelects() {
    // Inicializar select de moradores
    if (this.hasResidentTarget) {
      this.initializeResidentSelect()
    }
    
    // Inicializar select de marcas
    if (this.hasBrandTarget) {
      this.initializeBrandSelect()
    }
    
    // Inicializar select de cores
    if (this.hasColorTarget) {
      this.initializeColorSelect()
    }
  }
  
  initializeResidentSelect() {
    // Destruir instância anterior se existir
    if (this.residentTarget.tomselect) {
      this.residentTarget.tomselect.destroy()
    }
    
    // Pegar dados do data attribute
    const residentsData = JSON.parse(this.residentTarget.dataset.residents || '{}')
    
    // Preparar opções e grupos
    const optgroups = Object.keys(residentsData).map(building => ({
      value: building,
      label: building
    }))
    
    const options = Object.entries(residentsData).flatMap(([building, residents]) =>
      residents.map(resident => ({
        id: resident.id,
        name: `${resident.name} - Apt ${resident.apartment}`,
        apartment: resident.apartment,
        building_name: building
      }))
    )
    
    console.log("Inicializando Tom Select para moradores com", options.length, "opções")
    
    // Criar Tom Select
    this.residentSelect = new TomSelect(this.residentTarget, {
      valueField: 'id',
      labelField: 'name',
      searchField: ['name', 'apartment', 'building_name'],
      optgroupField: 'building_name',
      optgroupLabelField: 'label',
      optgroupValueField: 'value',
      optgroups: optgroups,
      options: options,
      placeholder: 'Digite o nome do morador ou condomínio...',
      create: false,
      maxItems: 1,
      render: {
        option: function(data, escape) {
          const firstLetter = data.name.charAt(0).toUpperCase()
          const nameOnly = data.name.split(' - ')[0]
          return `
            <div class="d-flex align-items-center py-2">
              <div class="avatar-circle me-3" style="width: 32px; height: 32px; background: #2563eb; color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 0.8rem;">
                ${escape(firstLetter)}
              </div>
              <div>
                <div class="fw-bold">${escape(nameOnly)}</div>
                <small class="text-muted">Apartamento ${escape(data.apartment)}</small>
              </div>
            </div>
          `
        },
        item: function(data, escape) {
          return `<div>${escape(data.name)}</div>`
        }
      }
    })
  }
  
  initializeBrandSelect() {
    // Destruir instância anterior se existir
    if (this.brandTarget.tomselect) {
      this.brandTarget.tomselect.destroy()
    }
    
    const commonBrands = [
      'Volkswagen', 'Chevrolet', 'Fiat', 'Ford', 'Toyota', 
      'Honda', 'Hyundai', 'Nissan', 'Renault', 'Peugeot',
      'Citroën', 'Jeep', 'BMW', 'Mercedes-Benz', 'Audi',
      'Mitsubishi', 'Subaru', 'Suzuki', 'Kia', 'Volvo'
    ]
    
    console.log("Inicializando Tom Select para marcas")
    
    this.brandSelect = new TomSelect(this.brandTarget, {
      create: true,
      createOnBlur: true,
      options: commonBrands.map(brand => ({ value: brand, text: brand })),
      placeholder: 'Selecione ou digite a marca...',
      maxItems: 1,
      render: {
        option_create: function(data, escape) {
          return '<div class="create">Adicionar <strong>' + escape(data.input) + '</strong>&hellip;</div>'
        }
      }
    })
  }
  
  initializeColorSelect() {
    // Destruir instância anterior se existir
    if (this.colorTarget.tomselect) {
      this.colorTarget.tomselect.destroy()
    }
    
    const commonColors = [
      'Branco', 'Preto', 'Prata', 'Cinza', 'Vermelho',
      'Azul', 'Bege', 'Dourado', 'Verde', 'Marrom',
      'Amarelo', 'Laranja', 'Rosa', 'Roxo', 'Vinho'
    ]
    
    console.log("Inicializando Tom Select para cores")
    
    this.colorSelect = new TomSelect(this.colorTarget, {
      create: true,
      createOnBlur: true,
      options: commonColors.map(color => ({ value: color, text: color })),
      placeholder: 'Selecione ou digite a cor...',
      maxItems: 1,
      render: {
        option_create: function(data, escape) {
          return '<div class="create">Adicionar <strong>' + escape(data.input) + '</strong>&hellip;</div>'
        }
      }
    })
  }
  
  destroySelects() {
    if (this.residentSelect) {
      this.residentSelect.destroy()
    }
    if (this.brandSelect) {
      this.brandSelect.destroy()
    }
    if (this.colorSelect) {
      this.colorSelect.destroy()
    }
  }
}
