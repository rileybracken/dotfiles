require 'rake'
require 'fileutils'

# Files and folders that get linked into the home directory as ~/.<name>.
# Anything not listed here stays in the repo only.
DOTFILES = %w[
  gitconfig
  gitignore_global
  tmux.conf
  vim
  vimrc
  zshrc
].freeze

REPO = File.expand_path(__dir__)

desc "link the dot files into the user's home directory"
task :install do
  replace_all = false

  DOTFILES.each do |file|
    source = File.join(REPO, file)
    target = File.join(Dir.home, ".#{file}")

    if File.symlink?(target) && File.readlink(target) == source
      puts "~/.#{file} is already linked"
      next
    end

    if File.exist?(target) || File.symlink?(target)
      unless replace_all
        print "overwrite ~/.#{file}? [ynaq] "
        case $stdin.gets.to_s.chomp
        when 'a'
          replace_all = true
        when 'y'
          # fall through to replace
        when 'q'
          exit
        else
          puts "skipping ~/.#{file}"
          next
        end
      end
      move_aside(target)
    end

    link_file(source, target)
  end

  create_gitconfig_local
  FileUtils.mkdir_p(File.join(Dir.home, '.tmp'))
end

# Machine-specific git settings (name, email) that stay out of the repo.
def create_gitconfig_local
  path = File.join(Dir.home, '.gitconfig.local')
  return if File.exist?(path)

  print "git user name: "
  name = $stdin.gets.to_s.chomp
  print "git email: "
  email = $stdin.gets.to_s.chomp

  if name.empty? || email.empty?
    puts "skipping ~/.gitconfig.local; create it later with [user] name and email"
    return
  end

  system('git', 'config', '--file', path, 'user.name', name)
  system('git', 'config', '--file', path, 'user.email', email)
  puts "created ~/.gitconfig.local"
end

desc "remove links in the home directory that point into this repo but aren't in DOTFILES"
task :clean do
  keep = DOTFILES.map { |file| File.join(Dir.home, ".#{file}") }

  Dir.glob(File.join(Dir.home, '.*')).each do |path|
    next unless File.symlink?(path)
    next if keep.include?(path)

    dest = File.readlink(path)
    next unless dest == REPO || dest.start_with?("#{REPO}/")

    puts "removing ~/#{File.basename(path)} -> #{dest}"
    File.delete(path)
  end
end

# Old links are removed; real files and folders are kept as a timestamped backup.
def move_aside(target)
  if File.symlink?(target)
    File.delete(target)
  else
    backup = "#{target}.backup-#{Time.now.strftime('%Y%m%d%H%M%S')}"
    puts "moving #{target.sub(Dir.home, '~')} to #{backup.sub(Dir.home, '~')}"
    File.rename(target, backup)
  end
end

def link_file(source, target)
  puts "linking #{target.sub(Dir.home, '~')}"
  File.symlink(source, target)
end
