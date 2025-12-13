class LinksController < ApplicationController
  def index
    @links = Link.order(created_at: :desc)
  end
  def new
    @link = Link.new
  end

  def create
    @link = Link.new(link_params)

    if @link.save
      render :create
    else
      render :new
    end
  end

  def show
    @link = Link.find_by!(code: params[:code])
    @link.increment!(:clicks)
    redirect_to @link.formatted_url, allow_other_host: true
  end

  private

  def link_params
    params.require(:link).permit(:original_url)
  end
end
