# frozen_string_literal: true

module ActionLink
  # A component that every action link inherits from.
  # It adds the API that all action links have in common.
  class Base < ApplicationComponent
    # The following options are common for all subclasses.

    # Authorization
    option :current_user # User passed to the policy
    option :policy_subject, as: :manual_policy_subject, default: -> {} # Record passed to the policy

    # Visualization
    option :icon, default: -> {}
    option :circle, default: -> { true }

    # The following options may vary for different subclasses.
    # Here, in the superclass, they're all defined as optional.
    option :class, as: :css_class, default: -> {}
    option :data, default: -> {}
    option :model, as: :manual_model, default: -> {}
    option :i18n_model, as: :manual_i18n_model, default: -> {}
    option :title, as: :manual_title, default: -> {}
    option :url, default: -> {}

    def permission?
      _policy.public_send(:"#{_action}?")
    end

    # Allows you to turn off the icon.
    def icon?
      icon != false
    end

    def circle?
      circle != false
    end

    def icon_name
      return icon.to_s if custom_icon?

      default_icon_name
    end

    def custom_icon?
      icon.is_a?(String) || icon.is_a?(Symbol)
    end

    def default_icon_name
      circle? ? self.class::ICON : self.class::ICON_NAKED
    end

    def icon_tag(name)
      helpers.content_tag :i, nil,
                          class: "o-acticon o-acticon--#{name}"
    end

    def options
      {
        title: _title,
        class: _class,
        data: _data,
        target: _target,
        method: http_method
      }
    end

    private

    # May be accessed and/or overriden in subclasses

    def i18n_title_key
      "action_link.titles.#{_action}"
    end

    def http_method; end
    def confirmation; end

    def default_confirmation_subject
      _title_subject_name
    end

    # Below this point, strictly internal to this superclass.
    # If you find yourself overwriting any of these methods, question the concept.
    # Don't call these methods from the view, either.

    # Options for `link_to`

    def _title
      return if manual_title == false

      # Sometimes the <a title> attribute has non-breaking spaces in it ` `.
      # ActionLink must not replace that with `&bnsp;` (though other HTML needs to be stripped).
      t(i18n_title_key, subject: strip_tags(_title_subject_name.gsub(' ', ' ')))
    end

    def _data
      (data || {}).merge(confirm: confirmation)
    end

    def _class
      ['c-action-link', css_class].join(' ').squish
    end

    def _target
      :_blank if url.to_s.start_with?('http:') || url.to_s.start_with?('https:')
    end

    def _additional_data
      { confirm: confirmation }
    end

    # Helpers

    def _model
      @_model ||= ::ActionLink::Model.call(manual_model:, url:)
    end

    # Converts a class like `::ActionLink::New` to the symbol `:new`.
    def _action
      return action if is_a?(::ActionLink::Custom)

      @_action ||= self.class.name[12..].underscore.to_sym
    end

    def _title_subject_name
      @_title_subject_name ||= ::ActionLink::TitleSubjectName.call(
        manual_title:,
        manual_i18n_model:,
        model: _model
      )
    end

    def _policy_subject
      manual_policy_subject ||
        _model ||
        raise("Expected a policy subject #{self}")
    end

    def _policy
      ::Pundit.policy!(current_user, _policy_subject)
    end
  end
end
