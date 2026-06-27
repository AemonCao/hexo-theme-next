{%- set old_comments = old_comments_for(page.path) %}
{%- if old_comments.length %}
<section class="comments old-comments" id="old-comments">
  <div class="old-comments-header">
    <h3 class="old-comments-title">历史评论</h3>
    <span class="old-comments-count">从旧评论系统迁移，共 {{ old_comments.length }} 条</span>
  </div>
  <ol class="old-comments-list">
    {%- for comment in old_comments %}
      <li class="old-comment-item" id="old-comment-{{ comment.id | escape }}">
        <div class="old-comment-meta">
          {%- if comment.link %}
            <a class="old-comment-author" href="{{ comment.link | escape }}" target="_blank" rel="noopener external nofollow noreferrer">{{ comment.nick | escape }}</a>
          {%- else %}
            <span class="old-comment-author">{{ comment.nick | escape }}</span>
          {%- endif %}
          {%- if comment.date %}
            <time datetime="{{ comment.createdAt | escape }}">{{ comment.date }}</time>
          {%- endif %}
          {%- if comment.replyNick %}
            <span class="old-comment-reply">回复 {{ comment.replyNick | escape }}</span>
          {%- endif %}
        </div>
        <div class="old-comment-content">{{ comment.content | escape }}</div>
      </li>
    {%- endfor %}
  </ol>
</section>
{%- endif %}

<div class="comments" id="giscus-comments"></div>
