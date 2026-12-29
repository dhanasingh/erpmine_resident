require_relative './lib/resident_hook'
require_relative './lib/resident_mcp_hook'

Redmine::Plugin.register :erpmine_resident do
  name 'ERPmine Resident Management plugin'
  author 'Adhi Software Pvt Ltd'
  description 'This is a plugin for Resident Management'
  version '2.1.2'
  url 'https://www.erpmine.org/projects/resident/wiki/Resident'
  author_url 'http://www.adhisoftware.co.in/'

  settings(partial: 'resident_settings', default: {})
end

Redmine::MenuManager.map :wktime_menu do |menu|
  menu.push :apartment, { controller: "rmresident", action: "get_resident_tabs" },
    caption: :label_resident, after: :wklead,
    if: Proc.new { Object.new.extend(RmresidentHelper).show_resident_menu }
end
