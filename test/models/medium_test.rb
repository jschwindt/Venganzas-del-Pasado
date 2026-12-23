require "test_helper"

class MediumTest < ActiveSupport::TestCase
  test "accepts mp3 files" do
    File.open(Rails.root.join("test/fixtures/files", "lavenganza_2015-01-02.mp3")) do |file|
      assert Medium.new(asset: file).valid?
    end
  end

  test "rejects files that are not mp3" do
    %w[.html .svg .png].each do |extension|
      Tempfile.create([ "upload", extension ]) do |file|
        file.write("<script>alert(1)</script>")
        file.flush

        medium = Medium.new(asset: file)

        assert_not medium.valid?, "#{extension} should be rejected"
        assert medium.errors[:asset].any? { |message| message.include?("mp3") }, medium.errors.full_messages.inspect
      end
    end
  end
end
