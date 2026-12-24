import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls how resources are versioned on the FHIR service
enum FhirResourceVersionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoVersion("no-version"),
  valueVersioned("versioned"),
  valueVersionedUpdate("versioned-update");

  static FhirResourceVersionPolicy fromValue(String value) => switch (value) {
    "no-version" => .valueNoVersion,
    "versioned" => .valueVersioned,
    "versioned-update" => .valueVersionedUpdate,
    _ => throw ArgumentError('Unknown FhirResourceVersionPolicy value: $value'),
  };
}
