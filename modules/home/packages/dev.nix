#programming stuff 
{pkgs, ...}:

{
  programs.java.enable = true;

  home.packages = with pkgs; [
    gcc 
    gnumake
    ripgrep
    fd
    fzf 
    lazygit 
    unzip 
    nodejs
    nixd
    jdk
    dnsutils

    (python3.withPackages (ps: with ps; [
      matplotlib
      numpy
      mss
      pillow
      pytesseract
      ase
      scipy
      torch
    ])) 

    #game dev
    godot-mono
    dotnet-sdk_8

    #rustlings
    cargo
    rustc
    clippy
    rustfmt
    rust-analyzer
    rustlings
  ];
}
