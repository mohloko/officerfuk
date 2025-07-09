class ContactsController < ApplicationController
  before_action :logged_in_user
  before_action :get_building, only: [:new, :create]

#  before_action :set_contact, only: [:edit, :update]


  def index
    @building = Building.find(params[:building_id])
    @contacts = @building.contacts
  end

  def new

    @contact = @building.contacts.build

  end

  def create
    @contact = @building.contacts.build(contact_params)
    if @contact.save
       flash[:info] = "Contato cadastrado!"
#      render 'index'
#      redirect_to root_url
#     redirect_to contact_url
#       redirect_to @building.contacts_path, notice: 'Contato criado.'
       redirect_to building_contacts_path, notice: 'Contato criado.'
     else
        render 'new'
    end


  end

  # GET /contacts/1
  def show
    @contact = Contact.find(params[:id])
#    @building = Building.find(params[:building_id])


  end

#  def edit 
#    @contact = @building.contacts.build(contact_params)
#    @contact = Contact.find(params[:id])
#    @buildings = Building.all
#    @building = Building.find(params[:building_id])
#       @contact = Contact.find(params[:id])

 #   @contact = Contact.find(params[:id])
#    @building = Contact.building.id
#  end

#  def update
#      @contact = Contact.find(params[:id])
#    if @contact.update(contact_params)
#      flash[:success] = "Contato Atualizado!"
#      redirect_to @contact
#    else
#      render 'edit'
#    end
#  end


# PATCH/PUT /contacts/1.json
#  def update
#    respond_to do |format|
#      if @contact.update(contact_params)
 #       format.html { redirect_to @contact, notice: 'contact was successfully updated.' }
  #      format.json { render :show, status: :ok, location: @contact }
   #   else
#        format.html { render :edit }
 #       format.json { render json: @contact.errors, status: :unprocessable_entity }
  #    end
   # end
#  end

  def edit
    @contact = Contact.find(params[:id])
#    @contact = @building.contacts.build(contact_params)

    @buildings = Building.all
#    @contact.cars.build
#@building = Building.find( params[:contact_id] )

#@contac = @building.contact
  end

  def update
    @contact = Contact.find(params[:id])
#    @contact = @building.contacts.build(contact_params)

# @building = @contact.building.find(params[:id])



    if @contact.update(contact_params)
      flash[:success] = "Contato atualizado!"
      redirect_to @contact
#       redirect_to building_contacts_path, notice: 'Contato atualizado'
    else
      render 'edit'
    end
  end

 def destroy
    @contact = Contact.find(params[:id])
    @contact.destroy
    flash[:success] = "Contato Excluído"
    redirect_to buildings_path
  end



private

  def get_building
    @building = Building.find(params[:building_id])
  end

#def set_contact
#    @contact = Contact.find(params[:id])
#@contact = Contact.find_by_id(params[:contact_id])

#  end

  def contact_params
    params.require(:contact).permit(:name, :phone, :phone2)
  end


end
