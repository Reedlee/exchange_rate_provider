class AddCnbProvider < ActiveRecord::Migration[8.1]
  def change
    return if Rails.env == 'test'

    Provider.find_or_create_by!(
      name: 'Czech National Bank',
      code: 'cnb',
      api_url: 'https://www.cnb.cz/en/financial-markets',
      time_zone: 'Europe/Prague'
    )
  end
end
