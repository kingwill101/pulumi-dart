import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the update run.
enum UpdateRunPropertiesState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueSucceeded("Succeeded"),
  valueInProgress("InProgress"),
  valueFailed("Failed");

  static UpdateRunPropertiesState fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Succeeded" => .valueSucceeded,
    "InProgress" => .valueInProgress,
    "Failed" => .valueFailed,
    _ => throw ArgumentError('Unknown UpdateRunPropertiesState value: $value'),
  };
}
