CREATE INDEX tweets_jsonb_data_gin_idx ON tweets_jsonb USING GIN (data jsonb_path_ops);

CREATE INDEX tweets_jsonb_text_english_gin_idx ON tweets_jsonb USING GIN (to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')));

CREATE INDEX tweets_jsonb_lang_idx ON tweets_jsonb ((data->>'lang'));

CREATE EXTENSION IF NOT EXISTS btree_gin;

CREATE INDEX tweets_jsonb_text_lang_gin_idx
ON tweets_jsonb
USING GIN (
    to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')),
    (data->>'lang')
);
