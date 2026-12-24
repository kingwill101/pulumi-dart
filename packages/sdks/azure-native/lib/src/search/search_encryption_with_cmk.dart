import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes how a search service should enforce compliance if it finds objects that aren't encrypted with the customer-managed key.
enum SearchEncryptionWithCmk(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled"),
  unspecified("Unspecified");

  static SearchEncryptionWithCmk fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    "Unspecified" => .unspecified,
    _ => throw ArgumentError('Unknown SearchEncryptionWithCmk value: $value'),
  };
}
