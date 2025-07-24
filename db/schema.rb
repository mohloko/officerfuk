# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.0].define(version: 2025_07_23_222217) do
  create_table "active_storage_attachments", charset: "utf8mb4", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", charset: "utf8mb4", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", charset: "utf8mb4", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "apartments", charset: "utf8mb4", force: :cascade do |t|
    t.string "number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "apartments_condominiums", id: false, charset: "utf8mb4", force: :cascade do |t|
    t.bigint "apartment_id"
    t.bigint "condominium_id"
    t.index ["apartment_id"], name: "index_apartments_condominiums_on_apartment_id"
    t.index ["condominium_id"], name: "index_apartments_condominiums_on_condominium_id"
  end

  create_table "appointments", charset: "utf8mb4", force: :cascade do |t|
    t.bigint "building_id", null: false
    t.bigint "visitor_id", null: false
    t.datetime "data_visita", null: false
    t.text "observacoes"
    t.string "status", default: "ativa"
    t.string "apartamento_visitado"
    t.string "autorizador"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_id", "data_visita"], name: "index_appointments_on_building_id_and_data_visita"
    t.index ["building_id"], name: "index_appointments_on_building_id"
    t.index ["data_visita"], name: "index_appointments_on_data_visita"
    t.index ["status"], name: "index_appointments_on_status"
    t.index ["visitor_id", "data_visita"], name: "index_appointments_on_visitor_id_and_data_visita"
    t.index ["visitor_id"], name: "index_appointments_on_visitor_id"
  end

  create_table "buildings", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "ramal"
    t.index ["id"], name: "index_buildings_on_id"
  end

  create_table "cars", charset: "utf8mb4", force: :cascade do |t|
    t.string "model"
    t.string "color"
    t.string "plate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "resident_id", null: false
    t.string "brand"
    t.index ["resident_id"], name: "index_cars_on_resident_id"
  end

  create_table "condominia", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "contacts", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.string "phone"
    t.bigint "building_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "phone2"
  end

  create_table "gates", charset: "utf8mb4", force: :cascade do |t|
    t.string "address"
    t.string "model"
    t.string "device"
    t.string "relay"
    t.integer "building_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.string "kind"
  end

  create_table "orders", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.string "apartment"
    t.string "recipient"
    t.string "delivered"
    t.string "mailbox"
    t.integer "building_id"
    t.integer "resident_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "people", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.string "rg"
    t.string "cpf"
    t.string "workphone"
    t.string "homephone"
    t.string "mobile"
    t.date "birth"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "residents", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.string "rg"
    t.string "cpf"
    t.string "workphone"
    t.string "homephone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "local"
    t.date "birthdate"
    t.string "mobile"
    t.string "tipo"
    t.string "apartment"
    t.string "email"
    t.bigint "building_id", null: false
    t.index ["building_id"], name: "building_id"
    t.index ["id"], name: "index_residents_on_id"
  end

  create_table "users", charset: "utf8mb4", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "password_digest"
    t.string "remember_digest"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  create_table "visitors", charset: "utf8mb4", force: :cascade do |t|
    t.string "nome"
    t.string "apartamento"
    t.string "telefone1"
    t.string "telefone2"
    t.string "email"
    t.string "rg"
    t.string "cpf"
    t.string "tipo"
    t.date "nascimento"
    t.bigint "building_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_id", "apartamento"], name: "index_visitors_on_building_id_and_apartamento"
    t.index ["building_id"], name: "index_visitors_on_building_id"
    t.index ["cpf"], name: "index_visitors_on_cpf"
    t.index ["rg"], name: "index_visitors_on_rg"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "appointments", "buildings"
  add_foreign_key "appointments", "visitors"
  add_foreign_key "cars", "residents"
  add_foreign_key "visitors", "buildings"
end
