import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the database transparent data encryption.
enum TransparentDataEncryptionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static TransparentDataEncryptionStatus fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown TransparentDataEncryptionStatus value: $value',
        ),
      };
}
