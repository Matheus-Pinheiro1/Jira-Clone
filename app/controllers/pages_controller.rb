class PagesController < ApplicationController
  def home
    return unless logged_in?

    base = current_user.reminders

    @overdue = base.overdue.limit(5)
    @upcoming = base.upcoming.limit(8)
    @done = base.done.limit(5)
  end
end
