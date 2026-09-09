{ config, lib, pkgs, ... }:

let
  # P052 (URW Palladio/Times clone) — from ArtifexSoftware/urw-base35-fonts
  p052 = pkgs.stdenv.mkDerivation {
    pname = "urw-p052-fonts";
    version = "20200910";
    src = pkgs.fetchzip {
      url = "https://github.com/ArtifexSoftware/urw-base35-fonts/archive/refs/tags/20200910.tar.gz";
      hash = "sha256-YQl5IDtodcbTV3D6vtJi7CwxVtHHl58fG6qCAoSaP4U=";
    };
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/fonts/truetype
      cp fonts/P052-*.ttf $out/share/fonts/truetype/
      runHook postInstall
    '';
  };

  # WenYuan Fonts (文渊) — from takushun-wu/WenYuanFonts
  wenyuan = pkgs.stdenv.mkDerivation {
    pname = "wenyuan-fonts";
    version = "1.010";
    src = pkgs.fetchurl {
      url = "https://github.com/takushun-wu/WenYuanFonts/releases/download/v1.010/WenYuanSansSC-TTF.7z";
      hash = "sha256-KuSGhAaMn84O7Axj7XejqhCIyXJQs5ZYyfvv06OqyO4=";
    };
    additionalSrc = pkgs.fetchurl {
      url = "https://github.com/takushun-wu/WenYuanFonts/releases/download/v1.010/WenYuanSerifSC-TTF.7z";
      hash = "sha256-QmyDYpdkLg2XiWXwD0Rdq/12n4PQGA5jV7XmPeLPy0o=";
    };
    nativeBuildInputs = [ pkgs.p7zip ];
    dontUnpack = true;
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/fonts/truetype
      7z x "$src" -o"$out/share/fonts/truetype" -y >/dev/null
      7z x "$additionalSrc" -o"$out/share/fonts/truetype" -y >/dev/null
      runHook postInstall
    '';
  };

  # TeX Gyre Math fonts (Pagella/Termes/Bonum/Schola/DejaVu) — from CTAN
  texgyre-math = pkgs.stdenv.mkDerivation {
    pname = "texgyre-math-fonts";
    version = "1.2";
    src = pkgs.fetchzip {
      url = "https://mirrors.ctan.org/fonts/tex-gyre-math.zip";
      hash = "sha256-Nyy6T5i+mtIlao44r7/cmKiYOXZ6FRUZSVGjV2+ldVM=";
    };
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/fonts/opentype
      cp opentype/texgyre*-math.otf $out/share/fonts/opentype/
      runHook postInstall
    '';
  };

  # Linux Libertine — nixpkgs 的家族名是 "Linux Libertine O",
  # 但 ilm 模板要精确 "Linux Libertine" (Typst 不走 fontconfig 别名),
  # 所以用 fonttools 重命名家族为 "Linux Libertine".
  libertine = pkgs.stdenv.mkDerivation {
    pname = "linux-libertine-exact";
    version = "5.3.0";
    src = pkgs.libertine;
    nativeBuildInputs = [ pkgs.python3Packages.fonttools ];
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/fonts/opentype
      for f in $src/share/fonts/opentype/public/LinLibertine*.otf; do
        python3 - "$f" "$out/share/fonts/opentype/$(basename "$f")" <<'PY'
import sys
from fontTools.ttLib import TTFont
src, dst = sys.argv[1], sys.argv[2]
f = TTFont(src)
for rec in f["name"].names:
    if rec.nameID in (1, 16):
        s = rec.toUnicode()
        if s.startswith("Linux Libertine O"):
            rec.string = ("Linux Libertine" + s[len("Linux Libertine O"):]).encode(rec.getEncoding())
f.save(dst)
PY
      done
      runHook postInstall
    '';
  };
in
{
  # Custom fonts not in nixpkgs
  fonts.packages = [
    pkgs.inter
    # ilm 模板所需: Linux Libertine / Iosevka / Fira Mono
    libertine
    pkgs.iosevka
    pkgs.fira-mono
    p052 wenyuan texgyre-math
  ];
}
