# frozen_string_literal: true

# First, build and boot a Rails application

require 'action_view'
require 'view_component/engine'
class MyApplication < Rails::Application
end

Rails.application.routes.draw do
  resource :home, only: [:show]

  namespace :sales do
    resources :orange_models, only: [:show]
  end
end

I18n.load_path += Dir[Rails.root.join('config/locales/*.yml')]

require 'action_controller'
class ApplicationController < ActionController::Base
end

# Second, make sure the ViewComponent gem is initialized

require 'view_component/base'
require 'action_controller/test_case'
ViewComponent::Base.config.generate.path = File.expand_path('../app/components', __dir__)

# Third, initialize the ActionLink gem

require 'action_link/engine'

# Our engine defers component loading with ActiveSupport.on_load(:action_view).
# In tests, the load hook may already have fired with an empty base list,
# so we ensure it has run before executing to_prepare blocks.
ActiveSupport.run_load_hooks(:action_view, ActionView::Base) if defined?(ActionView::Base)

ActionLink::Engine.config.to_prepare_blocks.each(&:call)

# Now we can load whatever we need for our tests

require 'view_component/test_helpers'
require 'view_component/test_case'
require_relative 'application_test'
require 'active_model'
require 'pundit'

class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end
end

# Now we can load this very gem

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'action_link'

require 'minitest/autorun'
