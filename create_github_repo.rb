#!/usr/bin/env ruby
require 'octokit'

puts "Create GitHub repository and push scripts"

# Get repository name
puts "Enter repository name:"
repo_name = gets.strip

puts "Enter description:"
repo_description = gets.strip
repo_description = "My Ruby learning scripts" if repo_description.empty?

# Create GitHub repository
token = ENV['GITHUB_TOKEN']
client = Octokit::Client.new(access_token: token)

repo = client.create_repository(
  repo_name,
  {
    description: repo_description,
    private: false,
    auto_init: false
  }
)

puts "Repository created: #{repo.html_url}"

# Set up local Git and push
system("git init")
system("git rm --cached test-repository") if Dir.exist?('test-repository/.git')
system("git add .")
system("git commit -m \"Initial commit\"")
system("git branch -M main")
system("git remote add origin #{repo.clone_url}")
system("git push -u origin main")

puts "Done! Repository: #{repo.html_url}"
