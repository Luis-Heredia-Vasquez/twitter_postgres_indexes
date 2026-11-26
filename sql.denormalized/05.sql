/*
 * Calculates the hashtags that are commonly used for English tweets containing
 * the word "coronavirus"
 */
WITH english_coronavirus_tweets AS (
    SELECT
        data->>'id' AS id_tweets,
        data
    FROM tweets_jsonb
    WHERE to_tsvector(
              'english',
              COALESCE(data->'extended_tweet'->>'full_text', data->>'text')
          ) @@ to_tsquery('english', 'coronavirus')
      AND data->>'lang' = 'en'
),
tags AS (
    SELECT DISTINCT
        id_tweets,
        '#' || (hashtag->>'text') AS tag
    FROM english_coronavirus_tweets
    CROSS JOIN LATERAL jsonb_array_elements(
        COALESCE(data->'entities'->'hashtags', '[]'::jsonb) ||
        COALESCE(data->'extended_tweet'->'entities'->'hashtags', '[]'::jsonb)
    ) AS hashtag

    UNION ALL

    SELECT DISTINCT
        id_tweets,
        '$' || (cashtag->>'text') AS tag
    FROM english_coronavirus_tweets
    CROSS JOIN LATERAL jsonb_array_elements(
        COALESCE(data->'entities'->'symbols', '[]'::jsonb) ||
        COALESCE(data->'extended_tweet'->'entities'->'symbols', '[]'::jsonb)
    ) AS cashtag
)
SELECT
    tag,
    count(*) AS count
FROM tags
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
