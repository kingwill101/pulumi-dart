import 'package:pulumi/pulumi.dart' as pulumi;

/// The Geo for CIDR advertising. Should be an Geo code.
enum Geo(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGLOBAL("GLOBAL"),
  valueAFRI("AFRI"),
  valueAPAC("APAC"),
  valueEURO("EURO"),
  valueLATAM("LATAM"),
  valueNAM("NAM"),
  valueME("ME"),
  valueOCEANIA("OCEANIA"),
  valueAQ("AQ");

  static Geo fromValue(String value) => switch (value) {
    "GLOBAL" => .valueGLOBAL,
    "AFRI" => .valueAFRI,
    "APAC" => .valueAPAC,
    "EURO" => .valueEURO,
    "LATAM" => .valueLATAM,
    "NAM" => .valueNAM,
    "ME" => .valueME,
    "OCEANIA" => .valueOCEANIA,
    "AQ" => .valueAQ,
    _ => throw ArgumentError('Unknown Geo value: $value'),
  };
}
