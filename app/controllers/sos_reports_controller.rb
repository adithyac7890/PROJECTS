class SosReportsController < ApplicationController
  before_action :set_sos_report, only: [ :show, :edit, :update, :destroy ]

  def index
    @sos_reports = SosReport.where(status: "active").order(created_at: :desc)
  end

  def show
  end

  def new
    @sos_report = SosReport.new
  end

  def create
    @sos_report = SosReport.new(sos_report_params)
    if @sos_report.save
      redirect_to sos_reports_path, notice: "🚨 SOS sent successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Optional - hide these if not using now
  def edit
  end

  def update
    if @sos_report.update(sos_report_params)
      redirect_to sos_reports_path, notice: "SOS report updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sos_report.destroy
    redirect_to sos_reports_path, notice: "SOS report deleted."
  end

  private

  def set_sos_report
    @sos_report = SosReport.find(params[:id])
  end

  def sos_report_params
    params.require(:sos_report).permit(:latitude, :longitude, :status)
  end
end
