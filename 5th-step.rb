# now i want to create a pull request
require 'octokit'
repo_dir = "./test-repository"
token = ENV['GITHUB_TOKEN']
repo = "iancoxey/test-repository"

client = Octokit::Client.new(access_token: token)

current_branch = nil
Dir.chdir(repo_dir) do
  current_branch = `git rev-parse --abbrev-ref HEAD`.strip
end

puts "Using repository: #{repo_dir}"

Dir.chdir(repo_dir) do
  pr = client.create_pull_request(
    repo, #repo
    "main", #branch
    current_branch, #head branch
    "our Pull Request", #title
    "Description of my stupid pull request") #body
end

puts "created pull request with #{current_branch}, #{client.last_response.data.html_url}, into #{repo}"

File.write('pr_number.txt', pr.number)
puts "Created PR ##{pr.number} and wrote it into pr_number.txt for later use."