/* global hexo */

'use strict';

const fs = require('fs');
const path = require('path');

let oldCommentsCache;

function normalizePath(input) {
  let path = String(input || '').trim();
  if (!path.startsWith('/')) path = `/${path}`;
  path = path.replace(/index\.html$/, '');
  if (!path.endsWith('/')) path += '/';
  return path;
}

function formatDate(iso, timezone) {
  if (!iso) return '';
  let date = new Date(iso);
  if (Number.isNaN(date.getTime())) return iso;

  return new Intl.DateTimeFormat('zh-CN', {
    timeZone: timezone || 'Asia/Shanghai',
    year    : 'numeric',
    month   : '2-digit',
    day     : '2-digit',
    hour    : '2-digit',
    minute  : '2-digit',
    hour12  : false
  }).format(date).replace(/\//g, '-');
}

function loadOldComments() {
  if (oldCommentsCache) return oldCommentsCache;

  const file = path.join(hexo.base_dir, 'source/_data/old_comments.json');
  if (!fs.existsSync(file)) {
    oldCommentsCache = {};
    return oldCommentsCache;
  }

  oldCommentsCache = JSON.parse(fs.readFileSync(file, 'utf8'));
  return oldCommentsCache;
}

hexo.extend.helper.register('old_comments_for', function(path) {
  const oldComments = loadOldComments();
  const comments = oldComments[normalizePath(path)] || [];
  const nickById = Object.create(null);

  comments.forEach(comment => {
    if (comment.id) nickById[comment.id] = comment.nick || 'Anonymous';
  });

  return comments.map(comment => ({
    id       : comment.id,
    nick     : comment.nick || 'Anonymous',
    link     : comment.link || '',
    createdAt: comment.createdAt || '',
    date     : formatDate(comment.createdAt, hexo.config.timezone),
    replyNick: comment.replyTo ? nickById[comment.replyTo] : '',
    content  : comment.content || ''
  }));
});
