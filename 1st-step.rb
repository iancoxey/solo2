#!/usr/bin/env ruby

#here we'll clone a repo into a local directory

repo_url = "https://github.com/iancoxey/test-repository.git"


# Clone the repository
system("git clone #{repo_url}")
puts "cloned the repo located at #{repo_url}"
