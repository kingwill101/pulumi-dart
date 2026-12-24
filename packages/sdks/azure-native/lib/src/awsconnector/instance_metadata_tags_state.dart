import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceMetadataTagsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("disabled"),
  enabled("enabled");

  static InstanceMetadataTagsState fromValue(String value) => switch (value) {
    "disabled" => .disabled,
    "enabled" => .enabled,
    _ => throw ArgumentError('Unknown InstanceMetadataTagsState value: $value'),
  };
}
