# typed: false
# frozen_string_literal: true

class ZshActCompletion < Formula
  desc "Zsh completions for act (for github)"
  homepage "https://github.com/Yarden-zamir/zsh-act-completion"
  url "{{URL}}"
  sha256 "{{SHA256}}"
  license "MIT"

  uses_from_macos "zsh" => :test

  def install
    zsh_completion.install "zsh/_act" => "_act"
  end

  test do
    script = <<~ZSH
      fpath=("#{zsh_completion}" $fpath)
      autoload -Uz compinit
      compinit -u -d "#{testpath}/zcompdump"
      autoload +X _act || exit 1
      print -r -- "act: $_comps[act] from $functions_source[_act]"
    ZSH
    assert_equal "act: _act from #{zsh_completion}/_act\n", shell_output("zsh -f -c '#{script}'")
  end
end
