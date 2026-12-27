require "test_helper"

class TicketTest < ActiveSupport::TestCase
  test "ticket must have a title" do
    ticket = tickets(:one)
    ticket.title = ""
    assert_not ticket.valid?
  end

  test "ticket must have a description" do
    ticket = tickets(:one)
    ticket.description = ""
    assert_not ticket.valid?
  end

  test "ticket must have a status" do
    ticket = tickets(:one)
    ticket.status = ""
    assert_not ticket.valid?
  end

  test "ticket must belong to a room" do
    ticket = tickets(:one)
    ticket.room = nil
    assert_not ticket.valid?
  end
end
