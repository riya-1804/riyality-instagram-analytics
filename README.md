# Riyality Content Performance Analysis

A SQL-based analysis of my Instagram content performance as a creator (@riyality1804),
exploring which content themes, formats, and engagement patterns drive the strongest
reach and audience growth.

## Why I built this
As a content creator with posts regularly reaching 90%+ non-follower audiences, I wanted
to move past gut instinct and actually quantify what's working — using SQL to analyze my
own real post-level data, while building data analytics skills for a career transition.

## Data
- Source: Instagram post-level insights, manually compiled across **30 Reels** posted
  between **December 2025 and July 2026**
- Fields tracked: views, reach, non-follower reach %, likes, comments, saves, shares,
  reposts, skip rate, average watch time, content theme, posting day

## Tools used
- SQLite (via DB Browser for SQLite)
- SQL for all analysis (see `schema_and_queries.sql`)

## Key questions explored
1. Which content theme drives the highest non-follower reach?
2. Does post format affect engagement rate?
3. Is there a best day to post?
4. Which content theme has the lowest skip rate (best attention retention)?
5. Which individual posts have the highest save rate?
6. Is reach trending up, flat, or down month over month?
7. Does higher average watch time correlate with higher reach?

## Findings

**1. Social Commentary is the strongest-performing content category, on two independent metrics.**
Social Commentary posts had both the highest average non-follower reach (91.8%) and the
lowest skip rate (34.2%) of any content theme — meaning this content wasn't just being
pushed harder by the algorithm, it was also holding viewer attention better than any other
category. Lifestyle content, despite being the most frequently posted theme (9 of 30 posts),
had the lowest average reach and lowest non-follower reach of all categories.
*Note: Social Commentary's reach average is based on a small sample and may be
influenced by one or two strong performers — a larger sample would help confirm consistency.*

**2. Reach grew substantially over 8 months, indicating sustained audience growth.**
Average monthly reach climbed dramatically from December 2025 to July 2026. This is a
consistent month-over-month trend rather than a single viral spike, suggesting real,
compounding audience growth.

**3. Watch time and skip rate both point to the same underlying driver: attention retention.**
Reels with 12+ seconds of average watch time reached nearly 5x further than Reels under
8 seconds. Combined with the skip rate finding above, this suggests that content which
hooks viewers in the first few seconds is the single biggest lever for algorithmic
distribution on this account.

**4. One post significantly outperformed on save rate, a stronger "value" signal than reach.**
A Brand Collab Reel had a save rate roughly 5x higher than any other post in the dataset,
combined with one of the highest reach numbers overall. High save rate suggests genuine
perceived value, not just algorithmic luck.

## Limitations
- **Post type**: all 30 posts in this dataset were Reels, so a Reel vs. Photo vs. Carousel
  comparison wasn't possible.
- **Day-of-week pattern**: reach appeared higher for certain days, but this is likely
  driven by one or two high-performing outlier posts rather than a reliable effect,
  given small per-day sample sizes.
- **Sample size**: 30 posts is a reasonable starting sample, but several content themes
  had only 2 posts each — averages for these should be treated as directional, not conclusive.

## Files
- `posts_template_1.csv` — raw post-level data
- `schema_and_queries.sql` — table schema + all 7 analysis queries
- `README.md` — this file
