module ApplicationHelper
  def status_badge(status)
    content_tag(:span, status.to_s.humanize, class: "badge badge-#{status}")
  end

  def stars(rating)
    return content_tag(:span, "Not rated", class: "muted") if rating.blank?
    content_tag(:span, ("★" * rating.to_i) + ("☆" * (5 - rating.to_i)), class: "stars", title: "#{rating}/5")
  end

  def when_label(time)
    time&.strftime("%a %d %b %Y, %H:%M")
  end
end
