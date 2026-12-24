import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the service.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFhir("fhir"),
  valueFhirStu3("fhir-Stu3"),
  valueFhirR4("fhir-R4");

  static Kind fromValue(String value) => switch (value) {
    "fhir" => .valueFhir,
    "fhir-Stu3" => .valueFhirStu3,
    "fhir-R4" => .valueFhirR4,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
