require "application_system_test_case"

class TicketsTest < ApplicationSystemTestCase
  test "visiting the tickets page" do
    visit tickets_url

    assert_selector "h1", text: "Tickets"
    assert_text "New ticket"
  end
end
