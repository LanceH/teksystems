require 'rails_helper'

RSpec.describe "weather/show", type: :view do
  it "renders attributes in <p>" do
    assign(:weather, frisco_hash)
    assign(:code, "200")
    assign(:cache, true)
    render

    expect(rendered).to match(/Frisco/)
    expect(rendered).to match("97")
    expect(rendered).to match("78")
  end
end
