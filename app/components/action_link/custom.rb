# frozen_string_literal: true

module ActionLink
  # An action link that indicates showing an existing record.
  class Custom < Base
    option :action

    erb_template <<~ERB.gsub("\n", '')
      <% if permission? %>
      <%= link_to(url, **options) do %>
      <%= content %>
      <% if icon? && icon_name.present? %><%= ' ' if content.present? %><%= icon_tag icon_name %><% end %>
      <% end %>
      <% else %>
      <%= content %>
      <% end %>
    ERB

    def icon_name
      return icon.to_s if icon.is_a?(String) || icon.is_a?(Symbol)

      nil
    end
  end
end
