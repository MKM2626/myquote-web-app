class HomeController < ApplicationController
  # GET /
  # displays the 10 most recent visible quotes on the homepage
  def index
    @quotes = Quote.where(visibility: true).includes(:philosopher, :user).order(created_at: :desc).take(10)
  end

  # GET /uquotes
  # shows quotes belonging to the currently logged in user, optionally filtered by keyword or category
  def uquotes
    keyword_query = params[:keyword_query] # search term from the form
    category_id   = params[:category_id] # category filter from the form

    # Start with current user's quotes, include related philosophers and categories
    @quotes = Quote.includes(:philosopher, :categories).where(user_id: session[:user_id]).order(created_at: :desc)

    # filters by keyword if present
    if keyword_query.present?
      @quotes = @quotes.left_outer_joins(:philosopher).where("quotes.quote LIKE :q OR quotes.comment LIKE :q OR philosophers.fname LIKE :q OR philosophers.lname LIKE :q", q: "%#{keyword_query}%")
    end

    # filters by category if present
    if category_id.present?
      @quotes = @quotes.joins(:categories).where(categories: { id: category_id })
    end

    # ensures the results are distinct in case of multiple categories
    @quotes = @quotes.distinct
  end
end
