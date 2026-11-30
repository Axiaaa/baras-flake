# baras-flake for Nix Users


Add the following to your `flake.nix`:
```nix
inputs = {
  baras = {
    url = "github:Axiaaa/baras-flake/";
  };
  # ...
}
```

Then add the following in `environment.systemPackages` from your `configuration.nix` : 
```nix
inputs.baras.packages.${pkgs.stdenv.hostPlatform.system}.default
```

Tested and working on NixOs (x86_64-linux) with Niri & Noctalia.
Feel free to open an issue if you encounter any issue !


### Troubleshooting

If an update somehow broke the flake for you, you can try to temporary use an old version and open an issue;
For that, just specify an old branch inside the flake input as such:
```nix
# [...]
  baras = {
    url = "github:Axiaaa/baras-flake/2026.11.29";
  };
# [...]
```
