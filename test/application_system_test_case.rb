require "test_helper"

# Capybara (<= 3.40.0) resets Chrome sessions with
# Storage.clearDataForOrigin(origin: "*"), which recent Chrome versions reject
# as an invalid URL. Fall back to clearing every cookie and the storage of the
# app server's origin. Remove once Capybara ships a fix.
module ChromeWildcardOriginResetFix
  private
    def execute_cdp(cmd, params = {})
      super
    rescue Selenium::WebDriver::Error::InvalidArgumentError
      raise unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

      super("Network.clearBrowserCookies")
      server = Capybara.current_session.server
      super(cmd, **params, origin: server.base_url) if server
    end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeWildcardOriginResetFix)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
end
