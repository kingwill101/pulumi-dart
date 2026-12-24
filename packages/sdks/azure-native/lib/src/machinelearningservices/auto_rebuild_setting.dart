import 'package:pulumi/pulumi.dart' as pulumi;

/// AutoRebuild setting for the derived image
enum AutoRebuildSetting(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  onBaseImageUpdate("OnBaseImageUpdate");

  static AutoRebuildSetting fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "OnBaseImageUpdate" => .onBaseImageUpdate,
    _ => throw ArgumentError('Unknown AutoRebuildSetting value: $value'),
  };
}
