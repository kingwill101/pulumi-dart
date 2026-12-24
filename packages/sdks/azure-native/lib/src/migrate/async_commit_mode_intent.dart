import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets user preference indicating intent of async commit mode.
enum AsyncCommitModeIntent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  highAvailability("HighAvailability"),
  disasterRecovery("DisasterRecovery");

  static AsyncCommitModeIntent fromValue(String value) => switch (value) {
    "None" => .none,
    "HighAvailability" => .highAvailability,
    "DisasterRecovery" => .disasterRecovery,
    _ => throw ArgumentError('Unknown AsyncCommitModeIntent value: $value'),
  };
}
