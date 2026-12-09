{ pkgs, lib, ... }:

{
  # Global packages available in all shells (including default)
  packages = with pkgs; [
    git
  ];

  profiles = {
    python = {
      languages.python = {
        enable = true;
        package = pkgs.python312;
        uv = {
          enable = true;
          # sync.enable = true;
        };
        packages = with pkgs.python312Packages; [
          fastapi
          matplotlib
          numpy
          pandas
          pyserial
          pytest
          requests
        ];
      };
      enterShell = ''
        echo -e "\e[45m Python dev shell activated \e[0m"
      '';
    };

    web = {
      languages.javascript = {
        enable = true;
        nodejs.enable = true;
        npm.enable = true;
      };
      enterShell = ''
        echo -e "\e[45m Web dev shell activated \e[0m"
      '';
    };

    cpp = {
      languages.cplusplus.enable = true;
      packages = with pkgs; [
        # clang
        # clang-tools # clang-tidy, clang-format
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
        env = {
          CC = "${pkgs.gcc}/bin/gcc";
          CXX = "${pkgs.gcc}/bin/g++";
          CFLAGS = "-Wall -Wextra -Werror";
          CXXFLAGS = "-Wall -Wextra -Werror";
        };
      */
      enterShell = ''
        echo -e "\e[45m C++ dev shell activated \e[0m"
      '';
    };

    java = {
      languages.java.enable = true;
      enterShell = ''
        echo -e "\e[45m Java dev shell activated \e[0m"
      '';
    };

    nix = {
      languages.nix.enable = true;
      packages = with pkgs; [
        compose2nix
        nixfmt-tree
        sops
      ];
      enterShell = ''
        echo -e "\e[45m Nix dev shell activated \e[0m"
      '';
    };

    network = {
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
      enterShell = ''
        echo -e "\e[45m Network dev shell activated \e[0m"
      '';
    };

    android = {
      android.enable = true;
      packages = with pkgs; [
        universal-android-debloater
      ];
      enterShell = ''
        echo -e "\e[45m Android dev shell activated \e[0m"
      '';
    };
  };
}
