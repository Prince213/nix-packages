{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "monotykamary-pi-math";
  version = "0.5.16";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "monotykamary";
    repo = "pi-math";
    rev = "6bb8d5d4fc8398d1fb3c8bcfdb13d6cea59772aa";
    hash = "sha256-a2yx6Syk4Hv7Pf5xz3Knv0iZgGvIcLfkZlXn9dQsHig=";
  };

  postPatch = ''
    cp ${./package-lock.json} package-lock.json
  '';

  npmDepsFetcherVersion = 2;
  npmDepsHash = "sha256-FGWNY0NYSVnR+jIEuR1XqY9AjPfF4MhKM73NO3QPkYA=";

  npmInstallFlags = [ "--omit=dev" ];

  dontNpmBuild = true;

  postInstall = ''
    cp -r $out/lib/node_modules/@monotykamary/pi-math/. $out
    rm -rf $out/lib
  '';

  meta = {
    description = "Render LaTeX as terminal images in Pi's TUI";
    homepage = "https://github.com/monotykamary/pi-math";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ prince213 ];
  };
})
