import 'package:pulumi/pulumi.dart' as pulumi;

/// The issue status
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  new_("New"),
  inProgress("InProgress"),
  mitigated("Mitigated"),
  closed("Closed"),
  canceled("Canceled");

  static Status fromValue(String value) => switch (value) {
    "New" => .new_,
    "InProgress" => .inProgress,
    "Mitigated" => .mitigated,
    "Closed" => .closed,
    "Canceled" => .canceled,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
