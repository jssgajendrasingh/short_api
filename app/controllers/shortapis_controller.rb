class ShortapisController < ApplicationController

  def new
    @short_api = Shortapi.new
  end

  def create
    @short_api = Shortapi.new(short_api_params)
    if @short_api.save
      @short_link = "#{request.base_url}/v1/#{@short_api.short_url}"
      redirect_to shortapi_url(@short_api)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    short_api = Shortapi.find(params[:id])
    @short_path = "#{request.base_url}/short/#{short_api.short_url}"
  end

  def short
    short_api = Shortapi.find_by(short_url: params[:code])
    redirect_to "#{request.base_url}/original/#{short_api.original_url}"
  end

  def original; end

  private

  def short_api_params
    params.require(:shortapi).permit(:original_url)
  end
end
