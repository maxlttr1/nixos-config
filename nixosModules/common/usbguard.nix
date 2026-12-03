{ lib, config, ... }:

{
  options = {
    custom.usbguard.enable = lib.mkEnableOption "Enables USBGuard.";
  };

  config = lib.mkIf config.custom.usbguard.enable {
    services.usbguard = {
      enable = true;
      rules =
        if config.networking.hostName == "terra-terra" then
          ''
            allow id 1d6b:0002 serial "0000:00:0d.0" name "xHCI Host Controller" hash "d3YN7OD60Ggqc9hClW0/al6tlFEshidDnQKzZRRk410=" parent-hash "Y1kBdG1uWQr5CjULQs7uh2F6pHgFb6VDHcWLk83v+tE=" with-interface 09:00:00 with-connect-type ""
            allow id 1d6b:0003 serial "0000:00:0d.0" name "xHCI Host Controller" hash "4Q3Ski/Lqi8RbTFr10zFlIpagY9AKVMszyzBQJVKE+c=" parent-hash "Y1kBdG1uWQr5CjULQs7uh2F6pHgFb6VDHcWLk83v+tE=" with-interface 09:00:00 with-connect-type ""
            allow id 1d6b:0002 serial "0000:00:14.0" name "xHCI Host Controller" hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" parent-hash "rV9bfLq7c2eA4tYjVjwO4bxhm+y6GgZpl9J60L0fBkY=" with-interface 09:00:00 with-connect-type ""
            allow id 1d6b:0003 serial "0000:00:14.0" name "xHCI Host Controller" hash "prM+Jby/bFHCn2lNjQdAMbgc6tse3xVx+hZwjOPHSdQ=" parent-hash "rV9bfLq7c2eA4tYjVjwO4bxhm+y6GgZpl9J60L0fBkY=" with-interface 09:00:00 with-connect-type ""
            allow id 0bda:0129 serial "20100201396000000" name "USB2.0-CRW" hash "om34qyRbPxnt/bsdFrR3g2SWxDVsInxWWsiFkDIyEnY=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" with-interface ff:06:50 with-connect-type "not used"
            allow id 13d3:56a2 serial "0x0001" name "USB2.0 HD UVC WebCam" hash "2vT8LDTEiBMzinmHemqNX0BH9JK6iHTINU+EJCrfcTI=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" with-interface { 0e:01:00 0e:02:00 0e:02:00 0e:02:00 0e:02:00 0e:02:00 0e:02:00 0e:02:00 0e:02:00 fe:01:01 } with-connect-type "hardwired"
            allow id 04f3:0c6c serial "" name "ELAN:ARM-M4" hash "Yj8wXnqsCmHLPfqmpZhlTt+sOs8w1f6Dk1VbSzggy/U=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" via-port "3-7" with-interface ff:00:00 with-connect-type "hardwired"
            allow id 8087:0026 serial "" name "" hash "Z5csNGxiUukPPZwSHPyUqpVCNagsfOSSNL2CfXhw4IY=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" via-port "3-10" with-interface { e0:01:01 e0:01:01 e0:01:01 e0:01:01 e0:01:01 e0:01:01 e0:01:01 e0:01:01 } with-connect-type "hardwired"
            allow id 04e8:6860 serial "RZCRB05565A" name "SAMSUNG_Android" hash "AVQVCSMl00gEySbd+ltvNU7pv9Mvc8fBOnZxUeeFp50=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" with-interface ff:42:01 with-connect-type "hotplug"
            allow id 045e:0b12 serial "3039373133383831313131303237" name "Controller" hash "nt5lDChNNb1PIclpidTd2XgZ8g9hwEG3aBb8nPAZdQI=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" with-interface { ff:47:d0 ff:47:d0 ff:47:d0 ff:47:d0 ff:47:d0 ff:47:d0 } with-connect-type "hotplug"
            allow id 248a:8514 serial "" name "Wireless Receiver" hash "zulK/NhJdmD5kjm5RpHh4JyiYVA28b37yd8ynD/biT4=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" with-interface { 03:01:02 03:01:01 } with-connect-type "hotplug"
          ''
        else if config.networking.hostName == "nexus-nexus" then
          ''
            allow id 1d6b:0002 serial "0000:00:14.0" name "xHCI Host Controller" hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" parent-hash "rV9bfLq7c2eA4tYjVjwO4bxhm+y6GgZpl9J60L0fBkY=" with-interface 09:00:00 with-connect-type ""
            allow id 1d6b:0003 serial "0000:00:14.0" name "xHCI Host Controller" hash "3Wo3XWDgen1hD5xM3PSNl3P98kLp1RUTgGQ5HSxtf8k=" parent-hash "rV9bfLq7c2eA4tYjVjwO4bxhm+y6GgZpl9J60L0fBkY=" with-interface 09:00:00 with-connect-type ""
            allow id 0603:00f2 serial "" name "USB Keyboard" hash "JqYsz/XufeXZ0nBcRIov2hTAlUpRFJJH0ZXQNpV9O+o=" parent-hash "jEP/6WzviqdJ5VSeTUY8PatCNBKeaREvo2OqdplND/o=" with-interface { 03:01:01 03:00:00 } with-connect-type "hotplug"
            allow id 1058:0740 serial "575842314139315632393431" name "My Passport 0740" hash "Jph/eDQhJlTSPJkPfPGOsmKcQOzT88FnmOlYWqNeqjo=" parent-hash "XCHNkqbiDxI/M86q3Xx/1NPsFNctpAcKPF2KF9AkPpY=" with-interface 08:06:50 with-connect-type "hotplug"
            allow id 0bda:9201 serial "133309273C47" name "Ugreen Storage Device" hash "6U4A1exQZGObPawYIfZN9phDQaAok0Aev2K5NBmTN/A=" parent-hash "XCHNkqbiDxI/M86q3Xx/1NPsFNctpAcKPF2KF9AkPpY=" with-interface { 08:06:50 08:06:62 } with-connect-type "hotplug"
            allow id 0bda:9201 serial "133309272746" name "Ugreen Storage Device" hash "sZuxPIvUhPd2pMwq/9lX+NN5Qen/DHBM7aEC5zUtoHI=" parent-hash "XCHNkqbiDxI/M86q3Xx/1NPsFNctpAcKPF2KF9AkPpY=" with-interface { 08:06:50 08:06:62 } with-connect-type "hotplug"
          ''
        else
          ''
            reject
          '';
    };
  };
}
