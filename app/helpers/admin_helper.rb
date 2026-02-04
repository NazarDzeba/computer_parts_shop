module AdminHelper
  def admin_nav_link(text, path, icon: nil)
    is_active = current_page?(path)
    link_to path, class: "admin-nav-link #{is_active ? 'active' : ''}" do
      content = []
      content << content_tag(:span, icon, class: "icon") if icon
      content << content_tag(:span, text)
      safe_join(content)
    end
  end

  def status_badge(status)
    content_tag :span, t("order_status.#{status}"), class: "status-badge status-#{status}"
  end

  def role_badge(role)
    content_tag :span, role.humanize, class: "role-badge role-#{role}"
  end

  def admin_page_title(title)
    content_for(:title, title)
  end
end