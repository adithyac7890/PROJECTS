require 'rails_helper'

RSpec.describe SosReport, type: :model do
  it "is valid with valid attributes" do
    report = SosReport.new(latitude: 12.9716, longitude: 77.5946, status: "Flood")
    expect(report).to be_valid
  end

  it "is invalid without latitude" do
    report = SosReport.new(longitude: 77.5946, status: "Flood")
    expect(report).not_to be_valid
  end

  it "is invalid without longitude" do
    report = SosReport.new(latitude: 12.9716, status: "Flood")
    expect(report).not_to be_valid
  end

  it "defaults to 'active' status if not provided" do
    report = SosReport.new(latitude: 12.9716, longitude: 77.5946)
    report.valid? # trigger validations and default setting
    expect(report.status).to eq("active")
  end
end
