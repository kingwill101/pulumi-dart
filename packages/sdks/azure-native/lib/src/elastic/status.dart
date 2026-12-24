import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of monitoring.
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInProgress("InProgress"),
  valueActive("Active"),
  valueFailed("Failed"),
  valueDeleting("Deleting");

  static Status fromValue(String value) => switch (value) {
    "InProgress" => .valueInProgress,
    "Active" => .valueActive,
    "Failed" => .valueFailed,
    "Deleting" => .valueDeleting,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
