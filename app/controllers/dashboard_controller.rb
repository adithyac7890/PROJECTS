class DashboardController < ApplicationController
  def index
    @reports_per_day = SosReport.group_by_day(:created_at).count
    @resolved_ratio = (SosReport.where(status: "Resolved").count.to_f / SosReport.count * 100).round(1) rescue 0
  end
end
