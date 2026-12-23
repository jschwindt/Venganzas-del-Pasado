require "test_helper"

class PublishServiceTest < ActiveSupport::TestCase
  test "sync_s3 passes separate arguments and tolerates failures" do
    [ true, false, nil ].each do |result|
      service = PublishService.new
      command = nil
      service.define_singleton_method(:system) { |*args| command = args; result }

      assert_nothing_raised { service.sync_s3("2026") }
      assert_equal %w[aws s3 sync], command.first(3)
      assert_includes command, "s3://s3.schwindt.org/dolina/2026/"
    end
  end
end
