#!/usr/bin/env ruby
require 'json'
JSON.parse(File.read('orca-tool.json'))
required = %w[
  README.md
  PROOF.md
  bin/learning-sidecar
  docs/host-research.md
  docs/learner-model.md
  skills/learning-sidecar/SKILL.md
  templates/learner-profile.md
]
missing = required.reject { |path| File.file?(path) }
abort "missing: #{missing.join(', ')}" if missing.any?
output = `LEARNING_SIDECAR_DIR=.tmp-learning bin/learning-sidecar teach --host codex --topic "test teaching" --watch docs/host-research.md`
abort 'missing /side output' unless output.include?('/side')
output = `LEARNING_SIDECAR_DIR=.tmp-learning bin/learning-sidecar teach --host claude --topic "test teaching"`
abort 'missing /btw output' unless output.include?('/btw')
system('rm', '-rf', '.tmp-learning')
puts 'learning-sidecar: ok'
