

#now we commit changes

repo_dir = "./test-repository"

puts "Using repository: #{repo_dir}"

Dir.chdir(repo_dir) do
  system("git status --porcelain")
end

Dir.chdir(repo_dir) do
  puts "Current directory: #{Dir.pwd}"
  puts "Git status:"
  system("git status")
  
  puts "\nAdding files..."
  result1 = system("git add .")
  puts "Add result: #{result1}"
  
  puts "\nCommitting..."
  result2 = system("git commit -m \"Initial commit\"")
  puts "Commit result: #{result2}"
end
