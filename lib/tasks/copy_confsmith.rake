# Simple test task to verify file loading
task :test_task do
  puts "Test task works!"
end

namespace :confsmith do
  desc "Copy confsmith.js from the gem to app/builds"
  task expose_js: :environment do
    require 'fileutils'

    # Find the confsmith gem specification
    gem_spec = Bundler.rubygems.find_name('confsmith').first

    if gem_spec.nil?
      puts "Error: confsmith gem not found. Make sure it's installed."
      exit 1
    end

    # Build the source path
    source_file = File.join(gem_spec.full_gem_path, 'app', 'assets', 'builds', 'confsmith.js')

    unless File.exist?(source_file)
      puts "Error: confsmith.js not found at #{source_file}"
      exit 1
    end

    # Create target directory if it doesn't exist
    target_dir = Rails.root.join('vendor', 'javascript')
    FileUtils.mkdir_p(target_dir)

    # Copy the file
    target_file = target_dir.join('confsmith.js')
    FileUtils.cp(source_file, target_file)

    puts "Successfully copied confsmith.js to #{target_file}"
  end
end
