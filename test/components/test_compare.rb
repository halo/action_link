# frozen_string_literal: true

class AppleModel
  include ActiveModel::API
end

class PearModel
  include ActiveModel::API
end

class AppleModelPolicy < ApplicationPolicy
  def compare?
    user == :yes
  end
end

class TestCompare < ApplicationTest
  def test_disallowed
    model = AppleModel.new
    current_user = :no

    component = ActionLink::Compare.new(url: :home, model:, current_user:)
    output = render_inline(component) { 'Hello, World!' }

    assert_equal('Hello, World!', output.to_html)
  end

  def test_allowed
    model = AppleModel.new
    current_user = :yes

    component = ActionLink::Compare.new(url: :home, model:, current_user:)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Compare Apple model" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--compare"></i></a>
    HTML

    assert_equal(expected_html, output.to_html)
  end

  def test_i18n_model
    model = AppleModel.new
    current_user = :yes

    component = ActionLink::Compare.new(url: :home, model:, i18n_model: PearModel, current_user:)
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Compare Pear model" class="c-action-link" href="/home">Hello, World! <i class="o-acticon o-acticon--compare"></i></a>
    HTML

    assert_equal(expected_html, output.to_html)
  end

  def test_invalid_i18n_model
    model = AppleModel.new
    current_user = :yes

    component = ActionLink::Compare.new(url: :home, model:, i18n_model: 'not me', current_user:)

    assert_raises ArgumentError do
      render_inline(component) { 'Hello, World!' }
    end
  end

  def test_extra_options
    model = AppleModel.new
    current_user = :yes

    component = ActionLink::Compare.new(url: :home, model:, current_user:, data: { cool: :thing })
    output = render_inline(component) { 'Hello, World!' }

    expected_html = <<~HTML.strip
      <a title="Compare Apple model" class="c-action-link" data-cool="thing" href="/home">Hello, World! <i class="o-acticon o-acticon--compare"></i></a>
    HTML

    assert_equal(expected_html, output.to_html)
  end

  def test_circle_false
    model = AppleModel.new
    current_user = :yes

    component = ActionLink::Compare.new(url: :home, model:, current_user:, circle: false)
    output = render_inline(component)

    expected_html = <<~HTML.strip
      <a title="Compare Apple model" class="c-action-link" href="/home"><i class="o-acticon o-acticon--arrows-opposite"></i></a>
    HTML

    assert_equal(expected_html, output.to_html)
  end
end
