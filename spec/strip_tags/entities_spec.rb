require "rails_helper"

class EntitiesMockRecord < Tableless
  attribute :foo
  strip_tags
end

describe "StripTags: entities" do
  it "leaves quotes and ampersands unescaped" do
    record = EntitiesMockRecord.new(foo: "<b>O'Riley</b> & \"Sons\" > <i>x</i>")
    record.valid?
    expect(record.foo).to eq("O'Riley & \"Sons\" > x")
  end

  it "does not unescape more than once" do
    record = EntitiesMockRecord.new(foo: "&amp;lt;")
    record.valid?
    expect(record.foo).to eq("&lt;")
  end
end
