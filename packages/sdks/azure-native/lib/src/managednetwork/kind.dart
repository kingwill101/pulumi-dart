import 'package:pulumi/pulumi.dart' as pulumi;

/// Responsibility role under which this Managed Network Group will be created
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueConnectivity("Connectivity");

  static Kind fromValue(String value) => switch (value) {
    "Connectivity" => .valueConnectivity,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
