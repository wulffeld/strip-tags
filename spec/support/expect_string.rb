def expect_string(field, value_70, value_71_plus)
  rails_version = Gem::Version.new(Rails.version)

  if rails_version >= Gem::Version.new("7.1")
    expect(field).to eq(value_71_plus)
  else
    expect(field).to eq(value_70)
  end
end
