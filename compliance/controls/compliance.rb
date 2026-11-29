control 'application-files' do
  impact 1.0
  title 'Required application files must exist'

  describe file('app.py') do
    it { should exist }
    it { should be_file }
  end

  describe file('requirements.txt') do
    it { should exist }
    it { should be_file }
  end
end


control 'debug-mode' do
  impact 1.0
  title 'Flask debug mode must not be enabled'

  describe file('app.py') do
    its('content') { should_not match /debug\s*=\s*True/ }
  end
end


control 'hardcoded-password' do
  impact 1.0
  title 'Application must not contain a hardcoded password'

  describe file('app.py') do
    its('content') { should_not match /password\s*=\s*["'][^"']+["']/i }
  end
end


control 'python-installed' do
  impact 1.0
  title 'Python 3 must be installed'

  describe command('python3 --version') do
    its('exit_status') { should eq 0 }
  end
end


control 'git-installed' do
  impact 0.5
  title 'Git must be installed'

  describe command('git --version') do
    its('exit_status') { should eq 0 }
  end
end


control 'passwd-permissions' do
  impact 0.7
  title '/etc/passwd must not be world writable'

  describe file('/etc/passwd') do
    it { should exist }
    it { should_not be_writable.by('other') }
  end
end


control 'shadow-security' do
  impact 1.0
  title '/etc/shadow must not be readable by other users'

  describe file('/etc/shadow') do
    it { should exist }
    it { should_not be_readable.by('other') }
  end
end
