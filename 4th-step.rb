# now i want to push my local changes to GH
repo_dir = "./test-repository"

puts "Using repository: #{repo_dir}"

current_branch = nil
Dir.chdir(repo_dir) do
  current_branch = `git rev-parse --abbrev-ref HEAD`.strip
end

Dir.chdir(repo_dir) do
  system("git push origin #{current_branch}")
end
