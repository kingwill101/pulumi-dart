import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets user preference indicating intent of multi-subnet configuration.
enum MultiSubnetIntent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  highAvailability("HighAvailability"),
  disasterRecovery("DisasterRecovery");

  static MultiSubnetIntent fromValue(String value) => switch (value) {
    "None" => .none,
    "HighAvailability" => .highAvailability,
    "DisasterRecovery" => .disasterRecovery,
    _ => throw ArgumentError('Unknown MultiSubnetIntent value: $value'),
  };
}
