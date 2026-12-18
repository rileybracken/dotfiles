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
  'claude/skills/decisions/SKILL.md'  => '.claude/skills/decisions/SKILL.md',
  'claude/CLAUDE.md'                  => '.claude/CLAUDE.md',
}.freeze

# Per-machine choices: rake install asks once and links the chosen file from
# the repo folder to the home path, which claude/CLAUDE.md imports.
MACHINE_CHOICES = [
  { prompt: 'is this machine for work or personal use?', dir: 'claude/machines', link: '.claude/machine.md' },
  { prompt: 'issue tracker for this machine?', dir: 'claude/issue-trackers', link: '.claude/issue-tracker.md' },
].freeze

# Claude Code plugins installed for this user only (never into a repo).
CLAUDE_PLUGINS = %w[mattpocock-skills@claude-plugins-official].freeze

# The private Me repo: how I work on every machine, and the coordinator
# playbook. It is cloned to ME_REPO and linked as a whole folder, since
# ~/.claude/me holds no runtime state. Everything refers to its files through
# ~/.claude/me, never the clone path. Until it is cloned, the link points at
# ME_MISSING, a stub that says so.
ME_REPO = 'Code/me'
ME_REMOTE = 'git@github.com:rileybracken/me.git'
ME_LINKS = { '.' => '.claude/me' }.freeze
ME_MISSING = 'claude/me-missing'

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
  MACHINE_CHOICES.each { |choice| choose_for_machine(**choice) }
  set_up_me
  install_claude_plugins
  FileUtils.mkdir_p(File.join(Dir.home, '.tmp'))
end

def choose_for_machine(prompt:, dir:, link:)
  target = File.join(Dir.home, link)
  if File.symlink?(target) && File.exist?(target)
    puts "~/#{link} uses #{File.basename(File.readlink(target), '.md')}"
    return
  end
  if File.exist?(target)
    puts "~/#{link} is a real file; leaving it alone"
    return
  end

  options = Dir.glob(File.join(REPO, dir, '*.md')).map { |f| File.basename(f, '.md') }.sort
  print "#{prompt} [#{options.join('/')}] "
  choice = $stdin.gets.to_s.chomp
  unless options.include?(choice)
    puts "skipping ~/#{link}; run rake install again to choose"
    return
  end

  File.delete(target) if File.symlink?(target)
  FileUtils.mkdir_p(File.dirname(target))
  link_file(File.join(REPO, dir, "#{choice}.md"), target)
end

def set_up_me
  repo = File.join(Dir.home, ME_REPO)
  unless File.directory?(repo)
    print "clone the private Me repo to ~/#{ME_REPO}? [yn] "
    if $stdin.gets.to_s.chomp == 'y'
      puts "couldn't clone #{ME_REMOTE}" unless system('git', 'clone', ME_REMOTE, repo)
    end
  end

  ME_LINKS.each do |file, home_path|
    real = File.expand_path(file, repo)
    stub = File.expand_path(file, File.join(REPO, ME_MISSING))
    # A clone without CLAUDE.md (an unmerged first PR) also gets the stub.
    source = File.exist?(File.join(repo, 'CLAUDE.md')) ? real : stub
    target = File.join(Dir.home, home_path)
    name = "~/#{home_path}"

    if File.symlink?(target)
      dest = File.readlink(target)
      if dest == source
        puts "#{name} is already linked"
        next
      end
      unless [REPO, repo].any? { |dir| dest == dir || dest.start_with?("#{dir}/") }
        puts "#{name} links somewhere else; leaving it alone"
        next
      end
      File.delete(target)
    elsif File.exist?(target)
      puts "#{name} is a real file or folder; leaving it alone"
      next
    end

    FileUtils.mkdir_p(File.dirname(target))
    link_file(source, target)
    puts "#{name} is the stub; clone ~/#{ME_REPO} and run rake install again" if source == stub
  end

  link_me_skills
end

# Claude finds skills only under ~/.claude/skills/<name>/, so each skill in
# the Me repo is linked file by file, through ~/.claude/me.
def link_me_skills
  me = File.join(Dir.home, ME_LINKS['.'])
  Dir.glob(File.join(me, 'skills', '*', 'SKILL.md')).sort.each do |source|
    skill = File.basename(File.dirname(source))
    target = File.join(Dir.home, '.claude', 'skills', skill, 'SKILL.md')
    name = "~/.claude/skills/#{skill}/SKILL.md"

    if File.symlink?(target) && File.readlink(target) == source
      puts "#{name} is already linked"
    elsif File.exist?(target) || File.symlink?(target)
      puts "#{name} already exists; leaving it alone"
    else
      FileUtils.mkdir_p(File.dirname(target))
      link_file(source, target)
    end
  end
end

def install_claude_plugins
  unless system('command -v claude >/dev/null 2>&1')
    puts 'skipping Claude Code plugins; install Claude Code first'
    return
  end

  installed = `claude plugin list 2>/dev/null`
  CLAUDE_PLUGINS.each do |plugin|
    if installed.include?(plugin)
      puts "#{plugin} is already installed"
    else
      puts "installing #{plugin}"
      system('claude', 'plugin', 'install', plugin, '--scope', 'user')
    end
  end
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
  home_paths = DOTFILES.values + MACHINE_CHOICES.map { |choice| choice[:link] } + ME_LINKS.values
  keep = home_paths.map { |home_path| File.join(Dir.home, home_path) }
  skills = File.join(Dir.home, '.claude', 'skills')
  # Skill links sit one folder down, so a renamed skill's old folder is checked too.
  candidates = Dir.glob(File.join(Dir.home, '.*')) +
               keep.map { |path| File.dirname(path) }.uniq.flat_map { |dir| Dir.glob(File.join(dir, '*')) } +
               Dir.glob(File.join(skills, '*', '*'))

  candidates.uniq.each do |path|
    next unless File.symlink?(path)
    next if keep.include?(path)

    dest = File.readlink(path)
    # A Me skill link is stale once its skill leaves the Me repo.
    me_skill = dest.start_with?(File.join(Dir.home, ME_LINKS['.'], 'skills') + '/') && !File.exist?(path)
    next unless dest == REPO || dest.start_with?("#{REPO}/") || me_skill

    puts "removing #{path.sub(Dir.home, '~')} -> #{dest}"
    File.delete(path)
    folder = File.dirname(path)
    Dir.rmdir(folder) if File.dirname(folder) == skills && Dir.empty?(folder)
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
