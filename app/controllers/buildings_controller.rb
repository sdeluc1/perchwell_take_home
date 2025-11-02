class BuildingsController < ApplicationController
    def index
        @buildings =
            Building
            .includes(:client, :building_custom_field_values, :custom_fields)
            .page(params[:page])
            .per(params[:per_page] || 10)

        render json: {
            status: "success",
            buildings: @buildings.map { |building| building_json(building) }
        }
    rescue => e
        render json: { status: "error", message: e.message }, status: :internal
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
end