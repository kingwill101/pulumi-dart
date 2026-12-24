import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceMetadataEndpointState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("disabled"),
  enabled("enabled");

  static InstanceMetadataEndpointState fromValue(String value) =>
      switch (value) {
        "disabled" => .disabled,
        "enabled" => .enabled,
        _ => throw ArgumentError(
          'Unknown InstanceMetadataEndpointState value: $value',
        ),
      };
}
