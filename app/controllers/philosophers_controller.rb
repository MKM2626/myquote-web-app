class PhilosophersController < ApplicationController
  # set @philosopher for actions that need a specific record
  before_action :set_philosopher, only: %i[ show edit update destroy ]
  # restricts all actions to administrators only
  before_action :require_admin

  # GET /philosophers or /philosophers.json
  # displays a list of all philosophers, optionally filtered by search keyword
  def index
    keyword = params[:keyword_query]

    @philosophers = Philosopher.all
    if keyword.present?
      # search by first name, last name, or bio
      @philosophers = @philosophers.where(
        "fname LIKE :q OR lname LIKE :q OR bio LIKE :q",
        q: "%#{keyword}%"
      )
    end
    # order alphabetically by last name, then first name
    @philosophers = @philosophers.order(:lname, :fname)
  end

  # GET /philosophers/1 or /philosophers/1.json
  # shows details of a single philosopher
  def show
  end

  # GET /philosophers/new
  # prepares a new philosopher object for the form
  def new
    @philosopher = Philosopher.new
  end

  # GET /philosophers/1/edit
  # edits an existing philosopher
  def edit
  end

  # POST /philosophers or /philosophers.json
  # creates a new philosopher in the database
  def create
    @philosopher = Philosopher.new(philosopher_params)

    respond_to do |format|
      if @philosopher.save
        # successfully created, redirect to show page
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully created." }
        format.json { render :show, status: :created, location: @philosopher }
      else
        # failed, re-render new form with errors
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /philosophers/1 or /philosophers/1.json
  # updates an existing philosopher
  def update
    respond_to do |format|
      if @philosopher.update(philosopher_params)
        # successfully updated, redirect to show page
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @philosopher }
      else
        # failed, re-render edit form with errors
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /philosophers/1 or /philosophers/1.json
  # removes a philosopher from the database
  def destroy
    @philosopher.destroy!

    respond_to do |format|
      format.html { redirect_to philosophers_path, notice: "Philosopher was successfully deleted.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_philosopher
      @philosopher = Philosopher.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def philosopher_params
      params.require(:philosopher).permit(:fname, :lname, :death, :birth, :bio)
    end
end
