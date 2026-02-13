class QuoteCategoriesController < ApplicationController
  # set @quote_category for actions that need a specific record
  before_action :set_quote_category, only: %i[ show edit update destroy ]
  # restrict access to administrators only
  before_action :require_admin

  # GET /quote_categories or /quote_categories.json
  # displays a list of all quote categories
  def index
    @quote_categories = QuoteCategory.all
  end

  # GET /quote_categories/1 or /quote_categories/1.json
  # shows a single quote category
  def show
  end

  # GET /quote_categories/new
  # prepares a new quote category for the form
  def new
    @quote_category = QuoteCategory.new
  end

  # GET /quote_categories/1/edit
  # edits an existing quote category
  def edit
  end

  # POST /quote_categories or /quote_categories.json
   # creates a new quote category in the database
  def create
    @quote_category = QuoteCategory.new(quote_category_params)

    respond_to do |format|
      if @quote_category.save
        #  successfully created, redirect to show page
        format.html { redirect_to @quote_category, notice: "Quote category was successfully created." }
        format.json { render :show, status: :created, location: @quote_category }
      else
        # failed, re-render new form with errors
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quote_categories/1 or /quote_categories/1.json
  # updates an existing quote category
  def update
    respond_to do |format|
      if @quote_category.update(quote_category_params)
        # successfully updated, redirect to show page
        format.html { redirect_to @quote_category, notice: "Quote category was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @quote_category }
      else
        # failed, re-render edit form with errors
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quote_categories/1 or /quote_categories/1.json
  # deletes a quote category
  def destroy
    @quote_category.destroy!

    respond_to do |format|
      format.html { redirect_to quote_categories_path, notice: "Quote category was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_quote_category
      @quote_category = QuoteCategory.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def quote_category_params
      params.require(:quote_category).permit(:category_id, :quote_id)
    end
end
