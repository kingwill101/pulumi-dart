import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector Status
enum ConnectorStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pROVISIONING("PROVISIONING"),
  rUNNING("RUNNING"),
  pAUSED("PAUSED"),
  fAILED("FAILED");

  static ConnectorStatus fromValue(String value) => switch (value) {
    "PROVISIONING" => .pROVISIONING,
    "RUNNING" => .rUNNING,
    "PAUSED" => .pAUSED,
    "FAILED" => .fAILED,
    _ => throw ArgumentError('Unknown ConnectorStatus value: $value'),
  };
}
