self: super: {
  nothing-font = super.stdenv.mkDerivation {
    pname = "nothing-font";
    version = "1.0";

    src = ./nothing;

    installPhase = ''
      mkdir -p $out/share/fonts/truetype/nothing-font
      cp $src/*.{ttf,otf} $out/share/fonts/truetype/nothing-font/
    '';

    meta = with super.lib; {
      description = "NothingFont custom typeface";
      license = licenses.ofl;
      platforms = platforms.all;
    };
  };

  apple-color-emojis = super.stdenv.mkDerivation {
    pname = "apple-color-emojis";
    version = "1.0";

    src = ./apple-color-emojis;

    installPhase = ''
      mkdir -p $out/share/fonts/truetype/apple-color-emojis
      cp $src/*.{ttf,otf} $out/share/fonts/truetype/apple-color-emojis/
    '';

    meta = with super.lib; {
      description = "Apple's colored emojis.";
      license = licenses.ofl;
      platforms = platforms.all;
    };
  };


}

