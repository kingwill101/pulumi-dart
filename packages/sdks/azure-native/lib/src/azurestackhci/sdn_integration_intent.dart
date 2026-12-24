import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the customer's intent for configuring SDN integration
enum SdnIntegrationIntent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enable("Enable"),
  disable("Disable");

  static SdnIntegrationIntent fromValue(String value) => switch (value) {
    "Enable" => .enable,
    "Disable" => .disable,
    _ => throw ArgumentError('Unknown SdnIntegrationIntent value: $value'),
  };
}
