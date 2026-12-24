import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the role eligibility schedule expiration
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAfterDuration("AfterDuration"),
  valueAfterDateTime("AfterDateTime"),
  valueNoExpiration("NoExpiration");

  static Type fromValue(String value) => switch (value) {
    "AfterDuration" => .valueAfterDuration,
    "AfterDateTime" => .valueAfterDateTime,
    "NoExpiration" => .valueNoExpiration,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
