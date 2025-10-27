

# now we try to create a branch using the new folder

repo_dir = "./test-repository"

puts "Using repository: #{repo_dir}"

puts "enter a name for your branch: "
branch_name = gets.chomp
puts "using branch name #{branch_name}"

Dir.chdir(repo_dir) do
  system("git checkout -b #{branch_name}")
end

 puts "created and switched to branch #{branch_name}"
 puts "now go edit your files and save" 