import 'package:pulumi/pulumi.dart' as pulumi;

/// The setting that controls whether authentication is enabled or disabled for TPM Attestation REST APIs.
enum TpmAttestationAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static TpmAttestationAuthenticationType fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown TpmAttestationAuthenticationType value: $value',
        ),
      };
}
