import 'package:pulumi/pulumi.dart' as pulumi;

/// Data policy of the storage Account.
enum DataPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCloud("Cloud"),
  valueLocal("Local");

  static DataPolicy fromValue(String value) => switch (value) {
    "Cloud" => .valueCloud,
    "Local" => .valueLocal,
    _ => throw ArgumentError('Unknown DataPolicy value: $value'),
  };
}
