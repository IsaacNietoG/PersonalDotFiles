{ config, pkgs, ... }:

{
  # Habilitamos FUSE para permitir 'allow_other'
  programs.fuse.userAllowOther = true;

  fileSystems."/home/mrtaichi/mrtaichi-server" = {
    device = "mrtaichi@100.73.70.8:/";
    fsType = "fuse.sshfs";
    options = [
      "allow_other"
      "IdentityFile=/home/mrtaichi/.ssh/id_ed25519"
      "x-systemd.automount"
      "x-systemd.idle-timeout=60"
      "reconnect"
      "_netdev"
      "user"
    ];
  };
}
