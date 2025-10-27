#now we merge the PR

require 'octokit'
repo_dir = "./test-repository"
token = ENV['GITHUB_TOKEN']
repo = "iancoxey/test-repository"

client = Octokit::Client.new(access_token: token)

puts "enter the pr number:"
pr_number = gets.chomp

client.merge_pull_request(repo, pr_number)

