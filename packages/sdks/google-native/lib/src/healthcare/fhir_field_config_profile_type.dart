import 'package:pulumi/pulumi.dart' as pulumi;

/// Base profile type for handling FHIR fields.
enum FhirFieldConfigProfileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  profileTypeUnspecified("PROFILE_TYPE_UNSPECIFIED"),
  keepAll("KEEP_ALL"),
  basic("BASIC"),
  cleanAll("CLEAN_ALL");

  static FhirFieldConfigProfileType fromValue(String value) => switch (value) {
    "PROFILE_TYPE_UNSPECIFIED" => .profileTypeUnspecified,
    "KEEP_ALL" => .keepAll,
    "BASIC" => .basic,
    "CLEAN_ALL" => .cleanAll,
    _ => throw ArgumentError(
      'Unknown FhirFieldConfigProfileType value: $value',
    ),
  };
}
