---
layout: archive
title: "Sitemap"
permalink: /sitemap/
author_profile: true
---

{% include base_path %}
<ul>
  <li><a href="{{ base_path }}/">About Me</a></li>
  {% for link in site.data.navigation.main %}
    {% if link.url contains "http" or link.url contains "#" %}{% continue %}{% endif %}
    {% if link.collection and site[link.collection].size == 0 %}{% continue %}{% endif %}
    {% if link.file %}
      {% assign matches = site.static_files | where: "path", link.url %}
      {% if matches.size == 0 %}{% continue %}{% endif %}
    {% endif %}
    <li><a href="{{ base_path }}{{ link.url }}">{{ link.title }}</a></li>
  {% endfor %}
</ul>
