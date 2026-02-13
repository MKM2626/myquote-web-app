class SearchController < ApplicationController
  # handles searching quotes by keyword and/or category
  def index
    # get search parameters from query string
    keyword_query = params[:keyword_query]
    category_id   = params[:category_id]

    # start with all public quotes, including optional philosopher join
    # admins can see all quotes; others only visible ones
    @quotematch = if is_administrator?
      Quote.left_outer_joins(:philosopher)
    else
      Quote.where(visibility: true).left_outer_joins(:philosopher)
    end

    # filter by keyword if provided
    if keyword_query.present?
      # search quotes, comments, and philosopher names
      @quotematch = @quotematch.where(
        "quotes.quote LIKE :q OR quotes.comment LIKE :q OR philosophers.fname LIKE :q OR philosophers.lname LIKE :q",
        q: "%#{keyword_query}%"
      )
    end

    # filter by category if provided
    if category_id.present?
      # join with categories and filter by selected category
      @quotematch = @quotematch.joins(:categories).where(categories: { id: category_id })
    end

    # ensure no duplicates from joins, and orders by date descending
    @quotematch = @quotematch.distinct.order(created_at: :desc)
  end
end
