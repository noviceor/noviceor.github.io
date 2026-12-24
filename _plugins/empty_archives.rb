# Keep empty archives out of both the site and the generated sitemap.
Jekyll::Hooks.register :site, :post_read do |site|
  site.pages.reject! do |page|
    collection = page.data["archive_collection"]
    collection && site.collections.fetch(collection).docs.empty?
  end
end
