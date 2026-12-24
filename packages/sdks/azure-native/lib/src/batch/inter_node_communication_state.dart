import 'package:pulumi/pulumi.dart' as pulumi;

/// This imposes restrictions on which nodes can be assigned to the pool. Enabling this value can reduce the chance of the requested number of nodes to be allocated in the pool. If not specified, this value defaults to 'Disabled'.
enum InterNodeCommunicationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static InterNodeCommunicationState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError(
      'Unknown InterNodeCommunicationState value: $value',
    ),
  };
}
