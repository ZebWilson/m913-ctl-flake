{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  libusb1,
}:

stdenv.mkDerivation rec {
  pname = "m913-ctl";
  version = "1.0.6";

  src = fetchFromGitHub {
    owner = "Qehbr";
    repo = "m913-ctl";
    rev = "v${version}";
    hash = "sha256-ajThk3yoIXeIXmu4KhOHSCLAp0U/cTSA8R/LLifocgY=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    libusb1
  ];

  postInstall = ''
    mkdir -p $out/lib/udev/rules.d

    rm -f $out/lib/udev/rules.d/99-m913.rules

    cat << 'EOF' > $out/lib/udev/rules.d/70-m913-ctl.rules
    # Redragon M913 Impact Elite (Wireless mode)
    SUBSYSTEM=="usb", ATTR{idVendor}=="25a7", ATTR{idProduct}=="fa07", TAG+="uaccess"

    # Redragon M913 Impact Elite (Wired mode)
    SUBSYSTEM=="usb", ATTR{idVendor}=="25a7", ATTR{idProduct}=="fa08", TAG+="uaccess"
    EOF
  '';

  meta = with lib; {
    description = "Linux configuration tool for the Redragon M913 Impact Elite wireless mouse";
    homepage = "https://github.com/Qehbr/m913-ctl";
    license = licenses.gpl3Only;
    platforms = platforms.linux;
  };
}
