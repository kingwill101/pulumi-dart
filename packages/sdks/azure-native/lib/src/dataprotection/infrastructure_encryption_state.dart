import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabling/Disabling the Double Encryption state
enum InfrastructureEncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static InfrastructureEncryptionState fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown InfrastructureEncryptionState value: $value',
        ),
      };
}
