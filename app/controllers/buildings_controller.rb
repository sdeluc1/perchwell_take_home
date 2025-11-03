class BuildingsController < ApplicationController
    skip_before_action :verify_authenticity_token

    def index
        buildings =
            Building
            .includes(:client, :building_custom_field_values)
            .page(params[:page])
            .per(params[:per_page] || 10)

        render json: {
            status: "success",
            buildings: buildings.map { |building| building_json(building) }
        }
    rescue => e
        render json: { status: "error", message: e.message }, status: :internal_server_error
    end

    def create
        building = Building.new(building_params)

        if building.save
            render json: { status: "success", building: building_json(building) }, status: :created
        else
            render json: { status: "error", message: building.errors.full_messages.join(", ") }, status: :unprocessable_entity
        end
    end

    def update
        building = Building.find(params[:id])
        if building.update(building_params)
            render json: { status: "success", building: building_json(building) }
        else
            render json: { status: "error", message: building.errors.full_messages.join(", ") }, status: :unprocessable_entity
        end
    end

    private

    def building_json(building)
        {
            id: building.id,
            address: building.address,
            city: building.city,
            state: building.state,
            zip: building.zip,
            client_name: building.client.name,
        }.merge(building.custom_field_values_hash)
    end

    def building_params
        params.require(:building).permit(
            :id, :address, :city, :state, :zip, :client_id,
            building_custom_field_values_attributes: [:id, :custom_field_id, :value]
        )
    end
end