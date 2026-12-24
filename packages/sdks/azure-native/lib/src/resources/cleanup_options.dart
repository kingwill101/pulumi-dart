import 'package:pulumi/pulumi.dart' as pulumi;

/// The clean up preference when the script execution gets in a terminal state. Default setting is 'Always'.
enum CleanupOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  always("Always"),
  onSuccess("OnSuccess"),
  onExpiration("OnExpiration");

  static CleanupOptions fromValue(String value) => switch (value) {
    "Always" => .always,
    "OnSuccess" => .onSuccess,
    "OnExpiration" => .onExpiration,
    _ => throw ArgumentError('Unknown CleanupOptions value: $value'),
  };
}
