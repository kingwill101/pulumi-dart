import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the service.
enum FhirServiceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFhirStu3("fhir-Stu3"),
  valueFhirR4("fhir-R4");

  static FhirServiceKind fromValue(String value) => switch (value) {
    "fhir-Stu3" => .valueFhirStu3,
    "fhir-R4" => .valueFhirR4,
    _ => throw ArgumentError('Unknown FhirServiceKind value: $value'),
  };
}
