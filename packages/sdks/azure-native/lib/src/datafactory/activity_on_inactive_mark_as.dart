import 'package:pulumi/pulumi.dart' as pulumi;

/// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
enum ActivityOnInactiveMarkAs(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  succeeded("Succeeded"),
  failed("Failed"),
  skipped("Skipped");

  static ActivityOnInactiveMarkAs fromValue(String value) => switch (value) {
    "Succeeded" => .succeeded,
    "Failed" => .failed,
    "Skipped" => .skipped,
    _ => throw ArgumentError('Unknown ActivityOnInactiveMarkAs value: $value'),
  };
}
