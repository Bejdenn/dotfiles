{
  self,
  inputs,
  ...
}:
let
  hostName = baseNameOf ./.;
in
{
  flake.nixosConfigurations.${hostName} = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.modules.nixos.base
      self.modules.nixos.tailscale
      {
        imports = [
          ./_hardware-configuration.nix
          ./_backup.nix
        ];
        networking.hostName = hostName;
      }
      (
        {
          pkgs,
          lib,
          config,
          ...
        }:
        {
          services = {
            miniflux = {
              enable = true;
              config = {
                BASE_URL = "https://miniflux.rohu-themis.ts.net";
                TRUSTED_REVERSE_PROXY_NETWORKS = "127.0.0.1/24";
                CREATE_ADMIN = false;
              }
              // lib.mapAttrs (name: value: if value then 1 else 0) {
                WEBAUTHN = true;
                HTTPS = true;
                DISABLE_LOCAL_AUTH = true;
                FETCHER_ALLOW_PRIVATE_NETWORKS = true;
              };
            };

            # FIXME: Libretranslate fails tests at the moment
            # libretranslate = {
            #   enable = true;
            #   updateModels = true;
            # };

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

            immich = {
              enable = true;
              mediaLocation = "/mnt/immich";
              group = "users";
              host = "127.0.0.1";
              settings = {
                server.externalDomain = "https://immich.rohu-themis.ts.net";
                machineLearning.facialRecognition.minFaces = 3;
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

            forgejo = {
              enable = true;
              package = pkgs.forgejo;
              settings.server =
                let
                  domain = "git.rohu-themis.ts.net";
                in
                {
                  DOMAIN = domain;
                  SSH_DOMAIN = domain;
                  ROOT_URL = "https://${domain}";
                  SSH_PORT = lib.lists.head config.services.openssh.ports;
                };
            };

            grimmory = {
              enable = true;
              host = "127.0.0.1";
              # The database stores these paths
              booksDir = "/books";
              bookdropDir = "/bookdrop";
              database.passwordFile = "/etc/grimmory/db-password";
            };

            mysql.settings.mysqld.bind-address = "127.0.0.1";

            openssh.enable = true;
          };

          systemd.tmpfiles.rules = [
            "d /books 0750 grimmory grimmory -"
            "d /bookdrop 0750 grimmory grimmory -"
          ];

          users.users.immich = {
            uid = 1039;
          };
        }
      )
    ];
  };
}
