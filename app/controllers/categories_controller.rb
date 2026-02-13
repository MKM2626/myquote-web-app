class CategoriesController < ApplicationController
  # callback to load the category for certain actions
  before_action :set_category, only: %i[ show edit update destroy ]
  # only administrators can access any action in this controller
  before_action :require_admin

  # GET /categories or /categories.json
  # displays all categories, optionally filtered by keyword
  def index
    # starts with all the categories
    @categories = Category.all

    # filters by keyword if provided in params
    if params[:keyword_query].present?
      @categories = @categories.where("category LIKE ?", "%#{params[:keyword_query]}%")
    end

    # orders the categories alphabetically by name
    @categories = @categories.order(:category)
  end

  # GET /categories/1 or /categories/1.json
  # shows a single category
  def show
  end

  # GET /categories/new
  # displays the form to create a new category
  def new
    @category = Category.new
  end

  # GET /categories/1/edit
  # displays the form to edit an existing category
  def edit
  end

  # POST /categories or /categories.json
  # creates a new category
  def create
    @category = Category.new(category_params)

    respond_to do |format|
      if @category.save
        # successful, redirect to the category show page
        format.html { redirect_to @category, notice: "Category was successfully created." }
        format.json { render :show, status: :created, location: @category }
      else
        # failed, re-render the form with validation errors
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /categories/1 or /categories/1.json
  # updates an existing category
  def update
    respond_to do |format|
      if @category.update(category_params)
        format.html { redirect_to @category, notice: "Category was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @category }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /categories/1 or /categories/1.json
  # deletes a category 
  def destroy
    @category.destroy!

    respond_to do |format|
      format.html { redirect_to categories_path, notice: "Category was successfully deleted.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_category
      @category = Category.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def category_params
      params.require(:category).permit(:category)
    end
end
