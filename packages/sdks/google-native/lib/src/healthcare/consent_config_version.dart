import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Specifies which consent enforcement version is being used for this FHIR store. This field can only be set once by either CreateFhirStore or UpdateFhirStore. After that, you must call ApplyConsents to change the version.
enum ConsentConfigVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  consentEnforcementVersionUnspecified(
    "CONSENT_ENFORCEMENT_VERSION_UNSPECIFIED",
  ),
  v1("V1");

  static ConsentConfigVersion fromValue(String value) => switch (value) {
    "CONSENT_ENFORCEMENT_VERSION_UNSPECIFIED" =>
      .consentEnforcementVersionUnspecified,
    "V1" => .v1,
    _ => throw ArgumentError('Unknown ConsentConfigVersion value: $value'),
  };
}
