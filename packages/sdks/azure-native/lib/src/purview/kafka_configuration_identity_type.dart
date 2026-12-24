import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity Type.
enum KafkaConfigurationIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned");

  static KafkaConfigurationIdentityType fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "SystemAssigned" => .systemAssigned,
        "UserAssigned" => .userAssigned,
        _ => throw ArgumentError(
          'Unknown KafkaConfigurationIdentityType value: $value',
        ),
      };
}
