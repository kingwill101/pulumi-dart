import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The FHIR specification version that this FHIR store supports natively. This field is immutable after store creation. Requests are rejected if they contain FHIR resources of a different version. Version is required for every FHIR store.
enum FhirStoreVersionHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  versionUnspecified("VERSION_UNSPECIFIED"),
  dstu2("DSTU2"),
  stu3("STU3"),
  r4("R4");

  static FhirStoreVersionHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "VERSION_UNSPECIFIED" => .versionUnspecified,
        "DSTU2" => .dstu2,
        "STU3" => .stu3,
        "R4" => .r4,
        _ => throw ArgumentError(
          'Unknown FhirStoreVersionHealthcareV1beta1 value: $value',
        ),
      };
}
