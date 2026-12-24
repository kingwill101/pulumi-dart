import 'package:pulumi/pulumi.dart' as pulumi;

/// Indication for database routing information from the data connection, by default only database routing information is allowed
enum DatabaseRouting(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingle("Single"),
  valueMulti("Multi");

  static DatabaseRouting fromValue(String value) => switch (value) {
    "Single" => .valueSingle,
    "Multi" => .valueMulti,
    _ => throw ArgumentError('Unknown DatabaseRouting value: $value'),
  };
}
