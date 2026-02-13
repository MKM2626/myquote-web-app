class QuotesController < ApplicationController
  # set @quote for actions that need a specific quote
  before_action :set_quote, only: %i[ show edit update destroy ]
  # requires user to be logged in for actions except viewing quotes
  before_action :require_login, except: [:index, :show]
  # only allows the quote owner or admin to edit, update, or destroy
  before_action only: %i[edit update destroy] do
    correct_user_or_admin(@quote.user_id)
  end

  
  # GET /quotes or /quotes.json
  # display all public quotes, newest first
  def index
    @quotes = Quote.where(visibility: true).order(created_at: :desc)
  end

  # GET /quotes/1 or /quotes/1.json
  # show a specific quote
  def show
  end

  # GET /quotes/new
  # prepares a new quote with 3 blank quote_categories for the form
  def new
    @quote = Quote.new
    3.times { @quote.quote_categories.build }
  end

  # GET /quotes/1/edit
  # Edits a specific quote, the authorisation is handled by before_action
  def edit
  end

  # POST /quotes or /quotes.json
  # create a new quote in the database
  def create
    @quote = Quote.new(quote_params)

    respond_to do |format|
      if @quote.save
        #sSuccessful creation, redirect to the quote show page
        format.html { redirect_to @quote, notice: "Quote was successfully created." }
        format.json { render :show, status: :created, location: @quote }
      else
        # failed creation, re-render the new form with errors
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quotes/1 or /quotes/1.json
  # update an existing quote
  def update
    respond_to do |format|
      if @quote.update(quote_params)
        # successful update, redirect to show with notice
        format.html { redirect_to @quote, notice: "Quote was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @quote }
      else
        # failed update, re-render edit form with errors
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quotes/1 or /quotes/1.json
  # removes a quote from the database
  def destroy
    @quote.destroy!
    # redirect to user's quotes page after deletion
    respond_to do |format|
      format.html { redirect_to your_quotes_path, notice: "Quote was successfully deleted.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_quote
      @quote = Quote.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def quote_params
      params.require(:quote).permit(:quote, :comment, :publication, :visibility, :user_id, :philosopher_id, quote_categories_attributes: [:id, :category_id, :_destroy])
    end
  end
