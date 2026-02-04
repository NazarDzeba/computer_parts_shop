module ApplicationHelper
  def page_title(title = nil)
    base_title = "Інтернет-магазин комп'ютерних комплектуючих"
    if title.present?
      "#{title} | #{base_title}"
    else
      base_title
    end
  end

  def flash_class(level)
    case level.to_sym
    when :notice, :success
      "flash-success"
    when :error, :alert
      "flash-error"
    when :warning
      "flash-alert"
    else
      "flash-#{level}"
    end
  end

  def status_color(status)
    case status.to_sym
    when :pending
      "warning"
    when :confirmed, :processing
      "info"
    when :shipped, :delivered, :active
      "success"
    when :cancelled, :out_of_stock
      "danger"
    else
      "secondary"
    end
  end

  def format_price(price)
    number_to_currency(price, unit: "₴", separator: ",", delimiter: " ", format: "%n %u")
  end

  def product_image_tag(product, options = {})
    if product.images.attached?
      image_tag product.images.first, options
    else
      content_tag :div, "Без фото", class: "product-image-placeholder"
    end
  end

  def stars_rating(rating)
    full_stars = rating.to_i
    empty_stars = 5 - full_stars
    
    ("★" * full_stars + "☆" * empty_stars).html_safe
  end

  def breadcrumb_separator
    content_tag :span, "›", class: "separator"
  end

  def ukrainian_pluralize(count, one, few, many)
    return many if count == 0
    
    last_digit = count % 10
    last_two_digits = count % 100
    
    if last_two_digits >= 11 && last_two_digits <= 19
      many
    elsif last_digit == 1
      one
    elsif last_digit >= 2 && last_digit <= 4
      few
    else
      many
    end
  end
end