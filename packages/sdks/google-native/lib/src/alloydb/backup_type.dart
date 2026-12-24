import 'package:pulumi/pulumi.dart' as pulumi;

/// The backup type, which suggests the trigger for the backup.
enum BackupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  onDemand("ON_DEMAND"),
  automated("AUTOMATED"),
  continuous("CONTINUOUS");

  static BackupType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "ON_DEMAND" => .onDemand,
    "AUTOMATED" => .automated,
    "CONTINUOUS" => .continuous,
    _ => throw ArgumentError('Unknown BackupType value: $value'),
  };
}
