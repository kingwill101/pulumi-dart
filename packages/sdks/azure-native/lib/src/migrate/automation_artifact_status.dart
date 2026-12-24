import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the status of automation artifacts.
enum AutomationArtifactStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotGenerated("NotGenerated"),
  valueGenerated("Generated");

  static AutomationArtifactStatus fromValue(String value) => switch (value) {
    "NotGenerated" => .valueNotGenerated,
    "Generated" => .valueGenerated,
    _ => throw ArgumentError('Unknown AutomationArtifactStatus value: $value'),
  };
}
