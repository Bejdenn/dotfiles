{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.solstheim = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.base
      self.nixosModules.tailscale
      {
        imports = [ ./_hardware-configuration.nix ];
        networking.hostName = "solstheim";
        home-manager.users.dennisbejze = _: {
          imports = [
            self.homeModules.neovim
            {
              # FIXME: The base profile for home-manager makes too many assumptions about
              # the target machine (e.g. 1Password needs to be installed for commit signing)
              # so I cannot import that but need these two lines home-manager.
              home.stateVersion = "25.11";
              programs.home-manager.enable = true;
            }
          ];
        };
      }
      inputs.home-manager.nixosModules.default
      {
        home-manager.useGlobalPkgs = true;
      }
      {
        services = {
          miniflux =
            let
              boolToInt = b: if b then 1 else 0;
            in
            {
              enable = true;
              config = {
                BASE_URL = "https://miniflux.rohu-themis.ts.net";
                TRUSTED_REVERSE_PROXY_NETWORKS = "127.0.0.1/24";
                WEBAUTHN = boolToInt true;
                HTTPS = boolToInt true;
                DISABLE_LOCAL_AUTH = boolToInt true;
                CREATE_ADMIN = false;
              };
            };

          libretranslate = {
            enable = true;
            updateModels = true;
          };

          karakeep = {
            enable = true;
            extraEnvironment = {
              PORT = "3001";
              OPENAI_API_KEY = "ollama";
              OPENAI_BASE_URL = "https://ollama.rohu-themis.ts.net/v1";
              INFERENCE_TEXT_MODEL = "gemma3";
              INFERENCE_IMAGE_MODEL = "llava";
              INFERENCE_ENABLE_AUTO_SUMMARIZATION = "true";
              INFERENCE_JOB_TIMEOUT_SEC = "180";
            };
          };

          paperless = {
            enable = true;
            domain = "paperless.rohu-themis.ts.net";
            database.createLocally = true;
            settings = {
              PAPERLESS_OCR_LANGUAGE = "deu+eng";
              PAPERLESS_CONSUMER_POLLING = 2;
              PAPERLESS_CONSUMER_RECURSIVE = true;
              PAPERLESS_OCR_DESKEW = false;
              PAPERLESS_PROXY_SSL_HEADER = "[\"HTTP_X_FORWARDED_PROTO\", \"https\"]";
              PAPERLESS_OCR_USER_ARGS = {
                optimize = 1;
                pdfa_image_compression = "lossless";
              };
            };
          };

          postgresql = {
            enable = true;
            identMap = ''
              superuser_map      root      postgres
              superuser_map      postgres  postgres
              superuser_map      /^(.*)$   \1
            '';
            authentication = ''
              local all       postgres peer  map=superuser_map
              local sameuser  all      peer  map=superuser_map
            '';
          };

          openssh.enable = true;
        };
      }
    ];
  };
}
