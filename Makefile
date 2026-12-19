.PHONY: start
start:
	docker run --rm -it -e PAGES_REPO_NWO=workman-layout/Workman -p 4000:4000 -v "$(CURDIR)":/site -w /site \
		-v workman-gems:/usr/local/bundle ruby:3.3 \
		sh -c "bundle install && bundle exec jekyll serve --host 0.0.0.0 --force_polling"
