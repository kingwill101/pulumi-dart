import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceMetadataProtocolState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("disabled"),
  enabled("enabled");

  static InstanceMetadataProtocolState fromValue(String value) =>
      switch (value) {
        "disabled" => .disabled,
        "enabled" => .enabled,
        _ => throw ArgumentError(
          'Unknown InstanceMetadataProtocolState value: $value',
        ),
      };
}
