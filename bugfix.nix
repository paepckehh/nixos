final: prev: {
  kmon = prev.kmon.overrideAttrs (finalAttrs: prevAttrs: {
    postInstall = ''
      installManPage $releaseDir/man/kmon.8
      installShellCompletion $releaseDir/completions/kmon.{bash,fish} \
        --zsh $releaseDir/completions/_kmon
      install -Dm644 $releaseDir/completions/kmon.elv \
        $out/share/elvish/lib/kmon.elv
    '';
  });
}
