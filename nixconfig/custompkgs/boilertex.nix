{
  lib,
  rustPlatform,
  fetchFromGitHub,
  nix-update-script,
  installShellFiles,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "boilertex";
  version = "0.1.1";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "L-Colombo";
    repo = "boilertex";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ZFHnaErY/jguF6ZUvI71l6RY6m+3fJH+yxGwjVOHGMQ=";
  };

  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    installManPage ./etc/man/boilertex.1
    installManPage ./etc/man/boilertex-generate.1
    installManPage ./etc/man/boilertex-list.1
    installManPage ./etc/man/boilertex-preview.1

    installShellCompletion etc/shell_comp/{_boilertex,boilertex.bash}
  '';

  cargoHash = "sha256-AVhxlyhnECAQ7J6Q2de8pdoWfwcjFvJvP/+ZMfOuHNQ=";

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "";
    homepage = "https://github.com/L-Colombo/boilertex";
    license = lib.licenses.mit;
    mainProgram = "boilertex";
  };
})
