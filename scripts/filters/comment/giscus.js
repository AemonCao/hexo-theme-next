/* global hexo */

'use strict';

const path = require('path');

// Add comment
hexo.extend.filter.register('theme_inject', injects => {
  const theme = hexo.theme.config;
  const giscus = theme.giscus || {};
  if (!giscus.enable || !giscus.repo || !giscus.repo_id || !giscus.category || !giscus.category_id) return;

  injects.comment.file('giscus', path.join(hexo.theme_dir, 'layout/_third-party/comments/giscus-container.swig'));

  injects.bodyEnd.file('giscus', path.join(hexo.theme_dir, 'layout/_third-party/comments/giscus.swig'));
});
