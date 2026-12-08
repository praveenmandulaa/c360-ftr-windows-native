# AI assistance and provider configuration

ChatGPT assisted with architecture, source adaptation, scripts, tests and documentation. The candidate performed local Windows setup, ran tests and benchmark, and reported results. Review this disclosure against your actual contribution before submission.

Mock mode requires no API key. For live Claude, configure AI_PROVIDER=claude, ANTHROPIC_API_KEY and CLAUDE_MODEL in ai-service/.env, then restart FastAPI. Use a model available to your account. Live Claude has not been verified; charges may apply. Never commit API keys. SQL result and Laravel validation remain authoritative regardless of provider.
