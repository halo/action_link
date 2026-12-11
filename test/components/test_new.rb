# frozen_string_literal: true

class RocketModel
  include ActiveModel::API
end

class SpeedModel
  include ActiveModel::API
end

class RocketModelPolicy < ApplicationPolicy
  def new?
    user == :yes
  end
end

class TestNew < ApplicationTest
  def test_disallowed
    model = RocketModel.new
    current_user = :no

    component = ActionLink::New.new(url: :home, model:, current_user:)
    output = render_inline(component) { 'Hello, World!' }

    assert_equal('Hello, World!', output.to_html)
  end

  def test_allowed
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Add Rocket model" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_non_breaking_spaces
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:, title: 'One Two')
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Add One Two" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_false_title
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:, title: false)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_i18n_model
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, i18n_model: SpeedModel, current_user:)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Add Speed model" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_invalid_i18n_model
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, i18n_model: 'not me', current_user:)

    assert_raises ArgumentError do
      render_inline(component) { 'Hello, World!' }
    end
  end

  def test_extra_options
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:, data: { cool: :thing })
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Add Rocket model" class="c-action-link" data-cool="thing" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_associative
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:, associative: true)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Assign Rocket model" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_multiple
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:, multiple: true)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Add Rocket model and more" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_associative_takes_precedence_over_multiple
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(
      url: :home, model:, current_user:, associative: true, multiple: true
    )
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Assign Rocket model" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--plus-circle"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end
end

class TestNewCircle < ApplicationTest
  def test_circle_false
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(url: :home, model:, current_user:, circle: false)
    output = render_inline(component)

    expected_html = <<~HTML.strip
      <a title="Add Rocket model" class="c-action-link" href="/home"><i class="o-acticon o-acticon--plus"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end

  def test_multiple_circle_false
    model = RocketModel.new
    current_user = :yes

    component = ActionLink::New.new(
      url: :home, model:, current_user:, multiple: true, circle: false
    )
    output = render_inline(component)

    expected_html = <<~HTML.strip
      <a title="Add Rocket model and more" class="c-action-link" href="/home"><i class="o-acticon o-acticon--plus-plus"></i></a>
    HTML
    assert_equal(expected_html, output.to_html)
  end
end
