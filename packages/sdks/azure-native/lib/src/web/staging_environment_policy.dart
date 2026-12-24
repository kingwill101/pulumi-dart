import 'package:pulumi/pulumi.dart' as pulumi;

/// State indicating whether staging environments are allowed or not allowed for a static web app.
enum StagingEnvironmentPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static StagingEnvironmentPolicy fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown StagingEnvironmentPolicy value: $value'),
  };
}
