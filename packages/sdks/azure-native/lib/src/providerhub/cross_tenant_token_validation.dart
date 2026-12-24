import 'package:pulumi/pulumi.dart' as pulumi;

/// The cross tenant token validation.
enum CrossTenantTokenValidation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ensureSecureValidation("EnsureSecureValidation"),
  passthroughInsecureToken("PassthroughInsecureToken");

  static CrossTenantTokenValidation fromValue(String value) => switch (value) {
    "EnsureSecureValidation" => .ensureSecureValidation,
    "PassthroughInsecureToken" => .passthroughInsecureToken,
    _ => throw ArgumentError(
      'Unknown CrossTenantTokenValidation value: $value',
    ),
  };
}
