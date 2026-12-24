import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum JobComparator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cONTAINS("CONTAINS"),
  eQ("EQ"),
  gT("GT"),
  gTE("GTE"),
  lT("LT"),
  lTE("LTE"),
  nE("NE"),
  sTARTSWITH("STARTS_WITH");

  static JobComparator fromValue(String value) => switch (value) {
    "CONTAINS" => .cONTAINS,
    "EQ" => .eQ,
    "GT" => .gT,
    "GTE" => .gTE,
    "LT" => .lT,
    "LTE" => .lTE,
    "NE" => .nE,
    "STARTS_WITH" => .sTARTSWITH,
    _ => throw ArgumentError('Unknown JobComparator value: $value'),
  };
}
