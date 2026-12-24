import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines whether to send email notifications from AMicrosoft Defender for Cloud to persons with specific RBAC roles on the subscription.
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  passed("Passed"),
  failed("Failed"),
  skipped("Skipped"),
  unsupported("Unsupported"),
  on("On"),
  off("Off");

  static State fromValue(String value) => switch (value) {
    "Passed" => .passed,
    "Failed" => .failed,
    "Skipped" => .skipped,
    "Unsupported" => .unsupported,
    "On" => .on,
    "Off" => .off,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
