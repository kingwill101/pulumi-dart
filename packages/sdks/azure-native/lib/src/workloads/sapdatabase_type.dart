import 'package:pulumi/pulumi.dart' as pulumi;

/// The database type.
enum SAPDatabaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hANA("HANA"),
  dB2("DB2");

  static SAPDatabaseType fromValue(String value) => switch (value) {
    "HANA" => .hANA,
    "DB2" => .dB2,
    _ => throw ArgumentError('Unknown SAPDatabaseType value: $value'),
  };
}
