import 'package:pulumi/pulumi.dart' as pulumi;

/// Account hosting model.
enum HostingModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWeb("Web"),
  valueConnectedContainer("ConnectedContainer"),
  valueDisconnectedContainer("DisconnectedContainer"),
  valueProvisionedWeb("ProvisionedWeb");

  static HostingModel fromValue(String value) => switch (value) {
    "Web" => .valueWeb,
    "ConnectedContainer" => .valueConnectedContainer,
    "DisconnectedContainer" => .valueDisconnectedContainer,
    "ProvisionedWeb" => .valueProvisionedWeb,
    _ => throw ArgumentError('Unknown HostingModel value: $value'),
  };
}
