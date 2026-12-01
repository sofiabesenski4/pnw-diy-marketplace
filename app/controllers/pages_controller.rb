# frozen_string_literal: true

# Static storefront pages, such as the store's legal terms.
class PagesController < StoreController
  def terms; end

  private

  def accurate_title
    'Terms and Conditions'
  end
end
