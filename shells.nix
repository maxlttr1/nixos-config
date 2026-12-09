{ pkgs, ... }:

{
  default = pkgs.mkShell {
    packages = [

    ];
    shellHook = ''
      echo -e "\e[45m Default dev shell activated \e[0m"
    '';
  };

  python = pkgs.mkShell {
    packages = with pkgs; [
      (python312.withPackages (
        p: with p; [
          matplotlib
          numpy
          pandas
          pyserial
          requests
          uv
        ]
      ))
    ];

    env.LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
      pkgs.stdenv.cc.cc.lib
      pkgs.libz
    ];

    shellHook = ''
      echo -e "\e[45m Python dev shell activated \e[0m"
    '';
  };

  web = pkgs.mkShell {
    packages = [
      pkgs.nodejs
    ];
    shellHook = ''
      echo -e "\e[45m Web dev shell activated \e[0m"
    '';
  };

  cpp = pkgs.mkShell {
    packages = with pkgs; [
      gcc
      #clang

      #clang-tools # clang-tidy, clang-format
      cppcheck

      automake
      cmake
      gnumake
      ninja

      # lldb
      gdb
      gdbgui
    ];

    /*
      CC = "${pkgs.gcc}/bin/gcc";
        CXX = "${pkgs.gcc}/bin/g++";
        CFLAGS = "-Wall -Wextra -Werror";
      CXXFLAGS = "-Wall -Wextra -Werror";
    */

    shellHook = ''
      echo -e "\e[45m C++ dev shell activated \e[0m"
    '';
  };

  java = pkgs.mkShell {
    packages = [
      pkgs.jdk
    ];
    shellHook = ''
      echo -e "\e[45m Java dev shell activated \e[0m"
    '';
  };

  nix = pkgs.mkShell {
    packages = with pkgs; [
      compose2nix
      nixfmt-tree
      sops
    ];

    shellHook = ''
      echo -e "\e[45m Nix dev shell activated \e[0m"
    '';
  };

  network = pkgs.mkShell {
    packages = with pkgs; [
      # DNS
      dig

      # Scanning
      nmap

      # Traffic
      tcpdump
      wireshark

      # HTTP & Debugging
      curl
      httpie
      openssl
      wget
    ];

    shellHook = ''
      echo -e "\e[45m Network dev shell activated \e[0m"
    '';
  };

  android = pkgs.mkShell {
    packages = with pkgs; [
      android-tools
      universal-android-debloater
    ];

    shellHook = ''
      echo -e "\e[45m Android dev shell activated \e[0m"
    '';
  };
}
