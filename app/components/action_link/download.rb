# frozen_string_literal: true

module ActionLink
  # An action link that indicates downloading a file.
  class Download < Show
    ICON = 'arrow-down-circle'
    ICON_NAKED = 'arrow-down'

    erb_template <<~ERB.gsub("\n", '')
      <% if permission? %>
      <%= link_to(url, **options.merge(target: :_blank)) do %>
      <%= content %>
      <% if icon? %><%= ' ' if content.present? %><%= icon_tag icon_name %><% end %>
      <% end %>
      <% else %>
      <%= content %>
      <% end %>
    ERB

    option :url
  end
end
