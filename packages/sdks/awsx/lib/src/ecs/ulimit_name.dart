import 'package:pulumi/pulumi.dart' as pulumi;

enum UlimitName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cORE("core"),
  cPU("cpu"),
  dATA("data"),
  fSIZE("fsize"),
  lOCKS("locks"),
  mEMLOCK("memlock"),
  mSGQUEUE("msgqueue"),
  nICE("nice"),
  nOFILE("nofile"),
  nPROC("nproc"),
  rSS("rss"),
  rTPRIO("rtprio"),
  rTTIME("rttime"),
  sIGPENDING("sigpending"),
  sTACK("stack");

  static UlimitName fromValue(String value) => switch (value) {
    "core" => .cORE,
    "cpu" => .cPU,
    "data" => .dATA,
    "fsize" => .fSIZE,
    "locks" => .lOCKS,
    "memlock" => .mEMLOCK,
    "msgqueue" => .mSGQUEUE,
    "nice" => .nICE,
    "nofile" => .nOFILE,
    "nproc" => .nPROC,
    "rss" => .rSS,
    "rtprio" => .rTPRIO,
    "rttime" => .rTTIME,
    "sigpending" => .sIGPENDING,
    "stack" => .sTACK,
    _ => throw ArgumentError('Unknown UlimitName value: $value'),
  };
}
