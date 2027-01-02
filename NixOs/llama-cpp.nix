{
  lib,
  pkgs,
  ...
}: let
  llama-cpp = pkgs.llama-cpp.override {cudaSupport = true;};
  llama-server = lib.getExe' llama-cpp "llama-server";
  modelDir = "/var/lib/llama-models";
in {
  environment.systemPackages = [llama-cpp];

  systemd.tmpfiles.rules = ["d ${modelDir} 0755 private users -"];

  # starts llama-server on the first request and stops it when idle
  services.llama-swap = {
    enable = true;
    listenAddress = ""; # all interfaces, restricted by IPAddressAllow below
    port = 9931;
    settings = {
      healthCheckTimeout = 300; # seconds a model may take to load
      globalTTL = 600; # unload after 10 idle minutes
      apiKeys = ["sk-linus-x1-llama"];
      models."default".cmd = "${llama-server} --host 127.0.0.1 --port \${PORT} -m ${modelDir}/Gemma4-26B-A4B-Uncensored-HauhauCS-Balanced-Q4_K_M.gguf --mmproj ${modelDir}/mmproj-Gemma4-26B-A4B-Uncensored-HauhauCS-Balanced-f16.gguf --no-mmproj-offload --cpu-moe -np 1 -ctk q8_0 -ctv q8_0";
    };
  };

  # only reachable from this machine and the tailnet
  systemd.services.llama-swap.serviceConfig = {
    IPAddressDeny = "any";
    IPAddressAllow = ["localhost" "100.64.0.0/10" "fd7a:115c:a1e0::/48"];
  };
}
