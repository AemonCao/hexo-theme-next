{%- if page.comments %}
<script>
NexT.utils.loadComments(document.querySelector('#giscus-comments'), () => {
  var giscus = document.createElement('script');
  giscus.src = 'https://giscus.app/client.js';
  giscus.async = true;
  giscus.crossOrigin = 'anonymous';
  giscus.setAttribute('data-repo', '{{ theme.giscus.repo }}');
  giscus.setAttribute('data-repo-id', '{{ theme.giscus.repo_id }}');
  giscus.setAttribute('data-category', '{{ theme.giscus.category }}');
  giscus.setAttribute('data-category-id', '{{ theme.giscus.category_id }}');
  giscus.setAttribute('data-mapping', '{{ theme.giscus.mapping }}');
  giscus.setAttribute('data-strict', '{{ theme.giscus.strict }}');
  giscus.setAttribute('data-reactions-enabled', '{{ theme.giscus.reactions_enabled }}');
  giscus.setAttribute('data-emit-metadata', '{{ theme.giscus.emit_metadata }}');
  giscus.setAttribute('data-input-position', '{{ theme.giscus.input_position }}');
  giscus.setAttribute('data-theme', '{{ theme.giscus.theme }}');
  giscus.setAttribute('data-lang', '{{ theme.giscus.lang }}');
  giscus.setAttribute('data-loading', '{{ theme.giscus.loading }}');
  document.querySelector('#giscus-comments').appendChild(giscus);
});
</script>
{%- endif %}
