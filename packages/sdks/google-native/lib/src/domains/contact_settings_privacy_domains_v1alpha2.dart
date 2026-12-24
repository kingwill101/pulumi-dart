import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Privacy setting for the contacts associated with the `Registration`.
enum ContactSettingsPrivacyDomainsV1alpha2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  contactPrivacyUnspecified("CONTACT_PRIVACY_UNSPECIFIED"),
  publicContactData("PUBLIC_CONTACT_DATA"),
  privateContactData("PRIVATE_CONTACT_DATA"),
  redactedContactData("REDACTED_CONTACT_DATA");

  static ContactSettingsPrivacyDomainsV1alpha2 fromValue(String value) =>
      switch (value) {
        "CONTACT_PRIVACY_UNSPECIFIED" => .contactPrivacyUnspecified,
        "PUBLIC_CONTACT_DATA" => .publicContactData,
        "PRIVATE_CONTACT_DATA" => .privateContactData,
        "REDACTED_CONTACT_DATA" => .redactedContactData,
        _ => throw ArgumentError(
          'Unknown ContactSettingsPrivacyDomainsV1alpha2 value: $value',
        ),
      };
}
