# ─── Test Framework ───────────────────────────────────────────────────

if test_framework == "rspec"
  say "📦 Setting up RSpec...", :cyan

  omakase_anchor = "  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]\n  gem \"rubocop-rails-omakase\", require: false\n"
  if File.exist?("Gemfile") && File.read("Gemfile").include?(omakase_anchor)
    insert_into_file "Gemfile",
      "\n  # RSpec for Rails 7+\n  gem \"rspec-rails\", \"~> 8.0\"\n",
      after: omakase_anchor
  else
    gems_to_add << {name: "rspec-rails", group: %i[development test]}
  end

  file ".rspec", "--require spec_helper\n" unless File.exist?(".rspec")
  file "spec/spec_helper.rb", <%= code("shared/rspec/spec_helper.rb") %> unless File.exist?("spec/spec_helper.rb")
  file "spec/rails_helper.rb", <%= code("shared/rspec/rails_helper.rb") %> unless File.exist?("spec/rails_helper.rb")

  remove_file "test" if fresh_app

  say "  RSpec configured ✓", :green
end

if use_starter_kit
  say "📦 Setting up starter kit tests (#{test_framework})...", :cyan

  # ─── Minitest files ──────────────────────────────────────────────
  if test_framework == "minitest"
<%= copy_dir("shared/starter_test_minitest", force: true) %>

    if use_teams
<%= copy_dir("shared/starter_teams_test_minitest", force: true) %>
    end

    # Add session helper require to test_helper.rb
    if File.exist?("test/test_helper.rb")
      insert_into_file "test/test_helper.rb",
        "\nrequire_relative \"test_helpers/session_test_helper\"\n",
        after: "require \"rails/test_help\"\n"

      insert_into_file "test/test_helper.rb",
        "\nclass ActiveSupport::TestCase\n  include SessionTestHelper\nend\n",
        before: /\z/
    end

    say "  Minitest files created ✓", :green
  end

  # ─── RSpec files ─────────────────────────────────────────────────
  if test_framework == "rspec"
<%= copy_dir("shared/starter_test_rspec", force: true) %>

    if use_teams
<%= copy_dir("shared/starter_teams_test_rspec", force: true) %>
    end

    say "  Starter kit specs created ✓", :green
  end
end
