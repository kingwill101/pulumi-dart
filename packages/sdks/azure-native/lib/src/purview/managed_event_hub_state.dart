import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the state of managed eventhub. If enabled managed eventhub will be created, if disabled the managed eventhub will be removed.
enum ManagedEventHubState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  disabled("Disabled"),
  enabled("Enabled");

  static ManagedEventHubState fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown ManagedEventHubState value: $value'),
  };
}
