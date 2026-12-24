import 'package:pulumi/pulumi.dart' as pulumi;

/// Major version of PostgreSQL database engine.
enum PostgresMajorVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource18("18"),
  resource17("17"),
  resource16("16"),
  resource15("15"),
  resource14("14"),
  resource13("13"),
  resource12("12"),
  resource11("11");

  static PostgresMajorVersion fromValue(String value) => switch (value) {
    "18" => .resource18,
    "17" => .resource17,
    "16" => .resource16,
    "15" => .resource15,
    "14" => .resource14,
    "13" => .resource13,
    "12" => .resource12,
    "11" => .resource11,
    _ => throw ArgumentError('Unknown PostgresMajorVersion value: $value'),
  };
}
