require "test_helper"

class RoomTest < ActiveSupport::TestCase
  test "room must have a name" do
    room = Room.new(name: "")
    assert_not room.valid?
  end

  test "room with a name is valid" do
    room = Room.new(name: "Room 103")
    assert room.valid?
  end
end
