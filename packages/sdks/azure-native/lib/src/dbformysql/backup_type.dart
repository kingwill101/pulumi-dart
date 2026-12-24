import 'package:pulumi/pulumi.dart' as pulumi;

enum BackupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fULL("FULL");

  static BackupType fromValue(String value) => switch (value) {
    "FULL" => .fULL,
    _ => throw ArgumentError('Unknown BackupType value: $value'),
  };
}
