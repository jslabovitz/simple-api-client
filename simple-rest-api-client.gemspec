Gem::Specification.new do |s|
  s.name          = 'simple-rest-api-client'
  s.version       = '0.2'
  s.summary       = 'Simple HTTP API client'
  s.author        = 'John Labovitz'
  s.email         = 'johnl@johnlabovitz.com'
  s.description   = %q{
    Simple HTTP API client.
  }
  s.homepage      = 'http://github.com/jslabovitz/simple-rest-api-client'
  s.license       = 'MIT'
  s.files         = `git ls-files`.split("\n")
  s.test_files    = `git ls-files -- {test,spec,features}/*`.split("\n")
  s.executables   = `git ls-files -- bin/*`.split("\n").map{ |f| File.basename(f) }
  s.require_path  = 'lib'

  s.add_dependency 'faraday', '~> 2.14'
  s.add_dependency 'faraday-detailed_logger', '~> 2.6'
  s.add_dependency 'faraday-follow_redirects', '~> 0.4'
  s.add_dependency 'hashstruct', '~> 1.6'
  s.add_dependency 'json', '~> 2.15'

  s.add_development_dependency 'bundler', '~> 2.7'
  s.add_development_dependency 'minitest', '~> 5.26'
  s.add_development_dependency 'minitest-power_assert', '~> 0.3'
  s.add_development_dependency 'rake', '~> 13.3'
  s.add_development_dependency 'simple-rake-tasks', '~> 0.1'
end