.PHONY: install playground serve

install:
	uv sync

playground:
	uvx google-agents-cli playground

serve:
	uv run python -m expense_agent.fast_api_app
