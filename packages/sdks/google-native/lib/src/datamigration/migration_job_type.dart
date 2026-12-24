import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The migration job type.
enum MigrationJobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  oneTime("ONE_TIME"),
  continuous("CONTINUOUS");

  static MigrationJobType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "ONE_TIME" => .oneTime,
    "CONTINUOUS" => .continuous,
    _ => throw ArgumentError('Unknown MigrationJobType value: $value'),
  };
}
