import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The migration job type.
enum MigrationJobTypeDatamigrationV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  oneTime("ONE_TIME"),
  continuous("CONTINUOUS");

  static MigrationJobTypeDatamigrationV1beta1 fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "ONE_TIME" => .oneTime,
        "CONTINUOUS" => .continuous,
        _ => throw ArgumentError(
          'Unknown MigrationJobTypeDatamigrationV1beta1 value: $value',
        ),
      };
}
