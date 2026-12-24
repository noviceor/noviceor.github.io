---
permalink: /
title: "About Me"
author_profile: true
redirect_from:
  - /about/
  - /about.html
---

I received my bachelor's degree in Automation from [Henan University](https://iao.henu.edu.cn/yw/Home.htm) in Kaifeng, Henan, China. During my undergraduate studies, I had the privilege of working with [Prof.&nbsp;Wei&nbsp;Li](https://ai.henu.edu.cn/info/1045/13362.htm), [Prof.&nbsp;Huaguang&nbsp;Shi](https://ai.henu.edu.cn/info/1043/17742.htm), and [Prof.&nbsp;Yi&nbsp;Zhou](https://ai.henu.edu.cn/info/1044/13222.htm).

I am currently pursuing a master's degree in the Faculty of Robot Science and Engineering at [Northeastern University](https://english.neu.edu.cn/) in Shenyang, China. I had the privilege of working with [Prof.&nbsp;Xinde&nbsp;Li](https://sft.neu.edu.cn/2026/1201/c12298a483904/page.htm).

My research interests include computer vision, machine learning, and computational imaging. My recent work focuses on **vision-language models (VLMs)**, **multimodal fusion**, and **photographic aesthetics**.

{% if site.data.news.size > 0 %}
{% include news.html %}
{% endif %}

{% if site.publications.size > 0 %}
## Recent Publications

{% include base_path %}
{% assign recent = site.publications | sort: 'year' | reverse %}
<div class="publications-list">
{% for post in recent limit:3 %}
  {% include publication-entry.html paper=post %}
{% endfor %}
</div>

[All publications]({{ base_path }}/publications/)
{% endif %}
