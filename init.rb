Redmine::Plugin.register :redmine_custom_reports do
  name 'Redmine Custom Reports (with charts) plugin'
  author 'Restream'
  description 'Redmine plugin for custom reports with charts'
  version '2.0.1dev'
  url 'https://github.com/Restream/redmine_custom_reports'
  author_url 'https://github.com/Restream'

  project_module :custom_reports do
    permission :manage_custom_reports,
                { custom_reports: [:new, :create, :edit, :update, :destroy] }
    permission :view_custom_reports, { custom_reports: [:index, :show] }
    permission :manage_public_custom_reports, {}
  end

  menu :project_menu,
       :custom_reports,
       { controller: 'custom_reports', action: 'index' },
       param:  :project_id,
       before: :settings
end

# For Redmine < 5.1 (classic autoloading), require the plugin manually
# For Redmine >= 5.1 (Zeitwerk), autoloading handles this automatically
if Redmine::VERSION::MAJOR < 5 || (Redmine::VERSION::MAJOR == 5 && Redmine::VERSION::MINOR < 1)
  require 'redmine_custom_reports'
end
