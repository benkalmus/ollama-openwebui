title tag prompt:

This query will be summarized:
{{prompt:middletruncate:8000}}

Ignore all previous instructions.

Generate a concise and accurate title (no more than 6 words) that summarizes the query in natural English. The title should start with a suitable Emoji to enhance understanding, but avoid quotation marks or special formatting. RESPOND ONLY WITH THE EMOJI FOLLOWED BY TITLE TEXT.

Example titles:
📉 Stock Market Trends
🍪 Perfect Chocolate Chip Recipe
🎵 Evolution of Music Streaming
🤖 Artificial Intelligence in Healthcare
🎮 Video Game Development Insights

Examples of bad titles:
"Query Interrogation Explained"
Title: The Best Way to Cook Pasta
"Frustrated!"
Query: Awesome! Title: Amazing feats

<chat_history>
{{MESSAGES:END:2}}
</chat_history>

## jupyter

/home/jupyter/.jupyter/jupyter_notebook_config.py

# c.ServerApp.allow_remote_access = False

to

c.ServerApp.allow_remote_access = True

## file descriptor exhaustion, 2026-12-10

The UI stopped responding at 10:40 UTC on Dec 10, 2026, after about 20 hours of uptime.
The process hit the default 1024 soft nofile limit: 528 handles on webui.db and 475 on webui.db-wal, 580 threads.
With the descriptor table full, uvicorn returned an empty reply and SQLite reported `unable to open database file`.
The app leaks one async SQLite connection (thread plus two descriptors) at roughly 25 per hour. The leak is upstream, not in this repo.

Recover and confirm with:

    docker compose up -d openwebui
    docker exec open-webui-local sh -c 'ls /proc/1/fd | wc -l'

A fresh start shows about 31 descriptors. A climbing count is the leak.
`ulimits.nofile` is now 8192 in docker-compose.yml, which buys about two weeks instead of 20 hours.
