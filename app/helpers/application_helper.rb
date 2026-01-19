module ApplicationHelper
  def asset_exists?(filename)
    Rails.application.assets_manifest.assets[filename].present? ||
    Rails.application.assets.find_asset(filename).present?
  rescue
    false
  end
end
