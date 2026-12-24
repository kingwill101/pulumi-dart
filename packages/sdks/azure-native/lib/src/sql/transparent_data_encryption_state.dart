import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the state of the transparent data encryption.
enum TransparentDataEncryptionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static TransparentDataEncryptionState fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown TransparentDataEncryptionState value: $value',
        ),
      };
}
