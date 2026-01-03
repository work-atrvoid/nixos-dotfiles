self: super: {
  customFonts = {
    nothing = super.stdenv.mkDerivation {
      pname = "nothing-font";
      version = "1.0";
      src = ./nothing;

      installPhase = ''
        mkdir -p $out/share/fonts/truetype/nothing
        cp $src/*.{ttf,otf} $out/share/fonts/truetype/nothing/
      '';
    };

    apple-color-emojis = super.stdenv.mkDerivation {
      pname = "apple-color-emojis";
      version = "1.0";
      src = ./apple-color-emojis;

      installPhase = ''
        mkdir -p $out/share/fonts/truetype/apple-emoji
        cp $src/*.{ttf,otf} $out/share/fonts/truetype/apple-emoji/
      '';
    };
  };
}
