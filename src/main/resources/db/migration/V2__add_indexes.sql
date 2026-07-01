-- articles: support joins/filters on user_id and ordering by created_at
CREATE INDEX idx_articles_user_id ON articles(user_id);
CREATE INDEX idx_articles_created_at ON articles(created_at);
-- slug already has a UNIQUE constraint which implicitly creates an index in SQLite

-- article_tags: support joins on both columns
CREATE INDEX idx_article_tags_article_id ON article_tags(article_id);
CREATE INDEX idx_article_tags_tag_id ON article_tags(tag_id);

-- article_favorites: composite PK covers (article_id, user_id) lookups;
-- add separate index on user_id for queries filtering by user alone
CREATE INDEX idx_article_favorites_user_id ON article_favorites(user_id);

-- follows: support lookups in both directions
CREATE INDEX idx_follows_user_id ON follows(user_id);
CREATE INDEX idx_follows_follow_id ON follows(follow_id);

-- comments: support lookup by article_id
CREATE INDEX idx_comments_article_id ON comments(article_id);

-- tags: support filtering by name
CREATE INDEX idx_tags_name ON tags(name);
