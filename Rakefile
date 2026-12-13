require 'rake'
require 'fileutils'

# Repo path => where it is linked, relative to the home directory.
# Anything not listed here stays in the repo only.
DOTFILES = {
  'gitconfig'         => '.gitconfig',
  'gitignore_global'  => '.gitignore_global',
  'tmux.conf'         => '.tmux.conf',
  'vim'               => '.vim',
  'vimrc'             => '.vimrc',
  'zshrc'             => '.zshrc',
  # Link only the file: ~/.config/herdr also holds sockets, logs and sessions.
  'herdr/config.toml' => '.config/herdr/config.toml',
  # Link only the skill files: ~/.claude also holds sessions, settings and other skills.
  'claude/skills/herdr/SKILL.md'      => '.claude/skills/herdr/SKILL.md',
  'claude/skills/agent-team/SKILL.md' => '.claude/skills/agent-team/SKILL.md',
}.freeze

REPO = File.expand_path(__dir__)

desc "link the dot files into the user's home directory"
task :install do
  replace_all = false

  DOTFILES.each do |file, home_path|
    source = File.join(REPO, file)
    target = File.join(Dir.home, home_path)
    name = "~/#{home_path}"

    if File.symlink?(target) && File.readlink(target) == source
      puts "#{name} is already linked"
      next
    end

    if File.exist?(target) || File.symlink?(target)
      unless replace_all
        print "overwrite #{name}? [ynaq] "
        case $stdin.gets.to_s.chomp
        when 'a'
          replace_all = true
        when 'y'
          # fall through to replace
        when 'q'
          exit
        else
          puts "skipping #{name}"
          next
        end
      end
      move_aside(target)
    end

    FileUtils.mkdir_p(File.dirname(target))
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
  keep = DOTFILES.values.map { |home_path| File.join(Dir.home, home_path) }
  candidates = Dir.glob(File.join(Dir.home, '.*')) +
               keep.map { |path| File.dirname(path) }.uniq.flat_map { |dir| Dir.glob(File.join(dir, '*')) }

  candidates.uniq.each do |path|
    next unless File.symlink?(path)
    next if keep.include?(path)

    dest = File.readlink(path)
    next unless dest == REPO || dest.start_with?("#{REPO}/")

    puts "removing #{path.sub(Dir.home, '~')} -> #{dest}"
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
