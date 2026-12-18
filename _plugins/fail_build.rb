# Liquid filter that aborts the build, for checks that must not be ignored:
#
#   {{ "some message" | fail_build }}
#
# Jekyll reports the exception as a "Liquid Exception" and `jekyll build` exits
# with a non-zero status. Note that GitHub Pages' standard build does not load
# _plugins; there the filter is unknown, so Liquid skips it and the message is
# output as text instead.

module Jekyll
  module FailBuildFilter
    def fail_build(msg)
      bad_file = @context.registers[:page]['path']
      raise Jekyll::Errors::FatalException, "In #{bad_file}: #{msg}"
    end
  end
end

Liquid::Template.register_filter(Jekyll::FailBuildFilter)
