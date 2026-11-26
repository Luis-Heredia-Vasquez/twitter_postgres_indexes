CREATE INDEX tweet_tags_tag_idx ON tweet_tags (tag);

CREATE INDEX tweet_tags_id_tweets_idx ON tweet_tags (id_tweets);

CREATE INDEX tweets_id_tweets_idx ON tweets (id_tweets);

CREATE INDEX tweets_text_english_gin_idx ON tweets USING GIN (to_tsvector('english', text));
