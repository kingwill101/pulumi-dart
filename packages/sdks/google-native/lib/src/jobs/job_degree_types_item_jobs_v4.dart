import 'package:pulumi/pulumi.dart' as pulumi;

enum JobDegreeTypesItemJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  degreeTypeUnspecified("DEGREE_TYPE_UNSPECIFIED"),
  primaryEducation("PRIMARY_EDUCATION"),
  lowerSecondaryEducation("LOWER_SECONDARY_EDUCATION"),
  upperSecondaryEducation("UPPER_SECONDARY_EDUCATION"),
  adultRemedialEducation("ADULT_REMEDIAL_EDUCATION"),
  associatesOrEquivalent("ASSOCIATES_OR_EQUIVALENT"),
  bachelorsOrEquivalent("BACHELORS_OR_EQUIVALENT"),
  mastersOrEquivalent("MASTERS_OR_EQUIVALENT"),
  doctoralOrEquivalent("DOCTORAL_OR_EQUIVALENT");

  static JobDegreeTypesItemJobsV4 fromValue(String value) => switch (value) {
    "DEGREE_TYPE_UNSPECIFIED" => .degreeTypeUnspecified,
    "PRIMARY_EDUCATION" => .primaryEducation,
    "LOWER_SECONDARY_EDUCATION" => .lowerSecondaryEducation,
    "UPPER_SECONDARY_EDUCATION" => .upperSecondaryEducation,
    "ADULT_REMEDIAL_EDUCATION" => .adultRemedialEducation,
    "ASSOCIATES_OR_EQUIVALENT" => .associatesOrEquivalent,
    "BACHELORS_OR_EQUIVALENT" => .bachelorsOrEquivalent,
    "MASTERS_OR_EQUIVALENT" => .mastersOrEquivalent,
    "DOCTORAL_OR_EQUIVALENT" => .doctoralOrEquivalent,
    _ => throw ArgumentError('Unknown JobDegreeTypesItemJobsV4 value: $value'),
  };
}
