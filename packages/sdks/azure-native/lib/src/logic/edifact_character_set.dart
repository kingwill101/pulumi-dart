import 'package:pulumi/pulumi.dart' as pulumi;

/// The EDIFACT frame setting characterSet.
enum EdifactCharacterSet(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueUNOB("UNOB"),
  valueUNOA("UNOA"),
  valueUNOC("UNOC"),
  valueUNOD("UNOD"),
  valueUNOE("UNOE"),
  valueUNOF("UNOF"),
  valueUNOG("UNOG"),
  valueUNOH("UNOH"),
  valueUNOI("UNOI"),
  valueUNOJ("UNOJ"),
  valueUNOK("UNOK"),
  valueUNOX("UNOX"),
  valueUNOY("UNOY"),
  valueKECA("KECA");

  static EdifactCharacterSet fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "UNOB" => .valueUNOB,
    "UNOA" => .valueUNOA,
    "UNOC" => .valueUNOC,
    "UNOD" => .valueUNOD,
    "UNOE" => .valueUNOE,
    "UNOF" => .valueUNOF,
    "UNOG" => .valueUNOG,
    "UNOH" => .valueUNOH,
    "UNOI" => .valueUNOI,
    "UNOJ" => .valueUNOJ,
    "UNOK" => .valueUNOK,
    "UNOX" => .valueUNOX,
    "UNOY" => .valueUNOY,
    "KECA" => .valueKECA,
    _ => throw ArgumentError('Unknown EdifactCharacterSet value: $value'),
  };
}
