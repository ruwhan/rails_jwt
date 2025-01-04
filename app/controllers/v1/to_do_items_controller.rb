module V1
  class ToDoItemsController < ApplicationController
    before_action :set_to_do_item, only: %i[ show update destroy ]

    # GET /to_do_items
    def index
      @to_do_items = ToDoItem.owned_by(current_user["id"])

      render json: @to_do_items
    end

    # GET /to_do_items/1
    def show
      render json: @to_do_item
    end

    # POST /to_do_items
    def create
      @to_do_item = ToDoItem.new(to_do_item_params)
      logger.debug "current_user: #{current_user.inspect}"
      @to_do_item.user_id = current_user["id"]

      if @to_do_item.save
        render json: @to_do_item, status: :created
      else
        render json: @to_do_item.errors, status: :unprocessable_entity
      end
    end

    # PATCH/PUT /to_do_items/1
    def update
      if @to_do_item.update(to_do_item_params)
        render json: @to_do_item
      else
        render json: @to_do_item.errors, status: :unprocessable_entity
      end
    end

    # DELETE /to_do_items/1
    def destroy
      @to_do_item.destroy!
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_to_do_item
        @to_do_item = ToDoItem.owned_by(current_user["id"]).find(params.expect(:id))
      end

      # Only allow a list of trusted parameters through.
      def to_do_item_params
        params.fetch(:to_do_item).permit(:title)
      end
  end
end
