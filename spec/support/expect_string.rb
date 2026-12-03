def expect_string(field, value_70, value_71_plus)
  rails_version = Gem::Version.new(Rails.version)

  if rails_version >= Gem::Version.new("8.1")
    # Rails 8.1 escapes single quotes in the output of strip_tags
    expect(field).to eq(value_71_plus.gsub("'", "&#39;"))
  elsif rails_version >= Gem::Version.new("7.1")
    expect(field).to eq(value_71_plus)
  else
    expect(field).to eq(value_70)
  end
end
