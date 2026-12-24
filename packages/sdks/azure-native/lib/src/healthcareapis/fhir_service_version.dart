import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of FHIR Service.
enum FhirServiceVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSTU3("STU3"),
  valueR4("R4");

  static FhirServiceVersion fromValue(String value) => switch (value) {
    "STU3" => .valueSTU3,
    "R4" => .valueR4,
    _ => throw ArgumentError('Unknown FhirServiceVersion value: $value'),
  };
}
