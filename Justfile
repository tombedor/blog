set shell := ["zsh", "-c"]
set dotenv-load := true

# Builds the production bundle
build:
	npm run build

# Starts the development server
serve:
	npm start

# Creates a new blog post with frontmatter and diagram directory
new-post title:
	./scripts/new-post.sh "{{title}}"

# Deploys the site to GitHub Pages
deploy:
	npm run check:social-cards && just test && ./scripts/check-new-posts.sh && GIT_USER=tombedor npm run deploy

# Builds ../elroy docs and publishes them to the DigitalOcean host managed by infrastructure/terraform
deploy-elroy-docs HOST="" PORT="22" USER="root" DEST_PATH="/opt/analytics/elroy-docs":
	#!/usr/bin/env bash
	set -euo pipefail

	if [ ! -d ../elroy ]; then
		echo "Expected sibling elroy repo at ../elroy"
		exit 1
	fi

	host="{{HOST}}"
	if [ -z "$host" ]; then
		host="${HOST_IP:-}"
	fi
	if [ -z "$host" ]; then
		host="$(terraform -chdir=infrastructure/terraform output -raw reserved_ip 2>/dev/null || terraform -chdir=infrastructure/terraform output -raw droplet_ip)"
	fi
	host="$(printf '%s' "$host" | tr -d '\r\n[:space:]')"
	if [ -z "$host" ]; then
		echo "No host configured. Set HOST, HOST_IP in .env, or terraform outputs."
		exit 1
	fi

	echo "Building Elroy docs from ../elroy"
	(
		cd ../elroy
		just docs-build
	)

	echo "Publishing docs to $host:{{DEST_PATH}}"
	tar -C ../elroy/site -czf - . | ssh -p "{{PORT}}" "{{USER}}@$host" "
		set -euo pipefail
		DEST_PATH='{{DEST_PATH}}'
		TMP_PATH=\"\${DEST_PATH}.incoming\"
		rm -rf \"\$TMP_PATH\"
		mkdir -p \"\$TMP_PATH\" \"\$DEST_PATH\"
		tar -xzf - -C \"\$TMP_PATH\"
		find \"\$DEST_PATH\" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
		cp -a \"\$TMP_PATH\"/. \"\$DEST_PATH\"/
		rm -rf \"\$TMP_PATH\"
	"

	echo "Elroy docs deployed to $host:{{DEST_PATH}}"

# Preview the deployed Elroy docs over the droplet IP using the Host header Caddy expects
preview-elroy-docs HOST="" REQUEST_PATH="/" SHOW_HEADERS="false":
	#!/usr/bin/env bash
	set -euo pipefail

	host="{{HOST}}"
	if [ -z "$host" ]; then
		host="${HOST_IP:-}"
	fi
	if [ -z "$host" ]; then
		host="$(terraform -chdir=infrastructure/terraform output -raw reserved_ip 2>/dev/null || terraform -chdir=infrastructure/terraform output -raw droplet_ip)"
	fi
	host="$(printf '%s' "$host" | tr -d '\r\n[:space:]')"
	if [ -z "$host" ]; then
		echo "No host configured. Set HOST, HOST_IP in .env, or terraform outputs."
		exit 1
	fi

	path="{{REQUEST_PATH}}"
	if [ -z "$path" ]; then
		path="/"
	fi

	if [ "{{SHOW_HEADERS}}" = "true" ]; then
		curl -k -i --resolve "elroy.bot:443:$host" "https://elroy.bot$path"
	else
		curl -k -L --resolve "elroy.bot:443:$host" "https://elroy.bot$path"
	fi

# Build and deploy a preview of the blog to preview.tombedor.dev. Set DRAFT to
# include one draft post without changing its frontmatter or exposing all drafts.
preview DRAFT="" HOST="" PORT="22" USER="root" DEST_PATH="/opt/analytics/blog-preview":
	#!/usr/bin/env bash
	set -euo pipefail

	host="{{HOST}}"
	if [ -z "$host" ]; then
		host="${HOST_IP:-}"
	fi
	if [ -z "$host" ]; then
		host="$(terraform -chdir=infrastructure/terraform output -raw reserved_ip 2>/dev/null || terraform -chdir=infrastructure/terraform output -raw droplet_ip)"
	fi
	host="$(printf '%s' "$host" | tr -d '\r\n[:space:]')"
	if [ -z "$host" ]; then
		echo "No host configured. Set HOST, HOST_IP in .env, or terraform outputs."
		exit 1
	fi

	if [ -n "{{DRAFT}}" ] && [ ! -f "blog/{{DRAFT}}.md" ] && [ ! -f "blog/{{DRAFT}}.mdx" ]; then
		echo "Draft post not found: {{DRAFT}}"
		exit 1
	fi

	if [ -n "{{DRAFT}}" ]; then
		echo "Building preview site with draft {{DRAFT}}..."
	else
		echo "Building preview site..."
	fi
	PREVIEW_DRAFT_SLUG="{{DRAFT}}" npm run build

	echo "Uploading to $host:{{DEST_PATH}}..."
	tar -C build -czf - . | ssh -p "{{PORT}}" "{{USER}}@$host" "
		set -euo pipefail
		DEST_PATH='{{DEST_PATH}}'
		TMP_PATH=\"\${DEST_PATH}.incoming\"
		rm -rf \"\$TMP_PATH\"
		mkdir -p \"\$TMP_PATH\" \"\$DEST_PATH\"
		tar -xzf - -C \"\$TMP_PATH\"
		find \"\$DEST_PATH\" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
		cp -a \"\$TMP_PATH\"/. \"\$DEST_PATH\"/
		rm -rf \"\$TMP_PATH\"
	"

	echo "Applying Caddy config..."
	scp -P "{{PORT}}" infrastructure/docker/caddy/Caddyfile "{{USER}}@$host:/opt/analytics/caddy/Caddyfile"
	scp -P "{{PORT}}" infrastructure/docker/docker-compose.yml "{{USER}}@$host:/opt/analytics/docker-compose.yml"
	ssh -p "{{PORT}}" "{{USER}}@$host" "cd /opt/analytics && docker compose up -d --no-deps caddy && docker compose exec -T caddy caddy reload --config /etc/caddy/Caddyfile"

	echo "Preview deployed → https://preview.tombedor.dev"

# Deploy exactly one draft post alongside the published site.
preview-draft slug HOST="" PORT="22" USER="root" DEST_PATH="/opt/analytics/blog-preview":
	just preview "{{slug}}" "{{HOST}}" "{{PORT}}" "{{USER}}" "{{DEST_PATH}}"

# Dual publish blog posts to elroy project
dual-publish:
	npm run dual-publish

# Refresh the Hacker News discussion links shown under posts
find-hn-threads:
	npm run find:hn-threads

# Export all excalidraw diagrams to PNG
export-diagrams:
	./scripts/excalidraw-export.sh -r static/diagrams

# Lint diagrams for text too small or scenes too wide on mobile
lint-diagrams *args:
	node scripts/lint-diagrams.mjs {{args}}

# Build, serve, and screenshot every page (desktop + mobile) to screenshots/ for design review
screenshots:
	node scripts/screenshot-pages.mjs

# Build and run the Playwright test suite
test:
	npm test

# Create a draft test newsletter for a specific post
newsletter-test post:
	node ./scripts/send-newsletter.mjs test "{{post}}"

# Create a draft newsletter for a specific post
newsletter-send post:
	node ./scripts/send-newsletter.mjs send "{{post}}"

# Create a draft newsletter filtered to subscribers who joined before a given date (YYYY-MM-DD)
newsletter-send-before post date:
	node ./scripts/send-newsletter.mjs send-before "{{post}}" "{{date}}"

# Run a SQL query against the production Listmonk database
listmonk-sql query:
	#!/usr/bin/env bash
	set -euo pipefail

	host="${HOST_IP:-}"
	if [ -z "$host" ]; then
		host="$(terraform -chdir=infrastructure/terraform output -raw reserved_ip 2>/dev/null || terraform -chdir=infrastructure/terraform output -raw droplet_ip)"
	fi
	host="$(printf '%s' "$host" | tr -d '\r\n[:space:]')"
	if [ -z "$host" ]; then
		echo "No host configured. Set HOST_IP in .env or restore the Terraform outputs."
		exit 1
	fi

	pg="$(ssh "root@$host" "docker ps -q --filter label=com.docker.compose.service=postgres | head -1")"
	if [ -z "$pg" ]; then
		echo "No running PostgreSQL Compose service found on $host."
		exit 1
	fi

	printf '%s' {{quote(query)}} | ssh "root@$host" "docker exec -i '$pg' psql -v ON_ERROR_STOP=1 -U postgres -d listmonk"
