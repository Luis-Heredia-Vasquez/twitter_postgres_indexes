/*
 * Calculates the hashtags that are commonly used with the hashtag #coronavirus
 */
WITH coronavirus_tweets AS (
    SELECT data->>'id' AS id_tweets, data
    FROM tweets_jsonb
    WHERE data @> '{"entities":{"hashtags":[{"text":"coronavirus"}]}}'
       OR data @> '{"extended_tweet":{"entities":{"hashtags":[{"text":"coronavirus"}]}}}'
),
tags AS (
    SELECT DISTINCT
        id_tweets,
        '#' || (hashtag->>'text') AS tag
    FROM coronavirus_tweets
    CROSS JOIN LATERAL jsonb_array_elements(
        COALESCE(data->'entities'->'hashtags', '[]'::jsonb) ||
        COALESCE(data->'extended_tweet'->'entities'->'hashtags', '[]'::jsonb)
    ) AS hashtag
)
SELECT
    tag,
    count(*) AS count
FROM tags
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
