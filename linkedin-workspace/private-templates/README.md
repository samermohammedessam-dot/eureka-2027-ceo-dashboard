# Private-tier templates

Empty schemas only. install.sh copies them into the private folder (`~/.claude/linkedin/` (private), by
default `linkedin-workspace/private/`, which git ignores) when a file is missing. Real data is never
committed. To keep private data durably, set `EUREKA_LI_PRIVATE_DIR` to a private synced folder on
your computer, or save a copy to your own Google Drive at the end of a cloud session.
