import 'package:pulumi/pulumi.dart' as pulumi;

enum JobEmploymentTypesItemJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  employmentTypeUnspecified("EMPLOYMENT_TYPE_UNSPECIFIED"),
  fullTime("FULL_TIME"),
  partTime("PART_TIME"),
  contractor("CONTRACTOR"),
  contractToHire("CONTRACT_TO_HIRE"),
  temporary("TEMPORARY"),
  intern("INTERN"),
  volunteer("VOLUNTEER"),
  perDiem("PER_DIEM"),
  flyInFlyOut("FLY_IN_FLY_OUT"),
  otherEmploymentType("OTHER_EMPLOYMENT_TYPE");

  static JobEmploymentTypesItemJobsV4 fromValue(String value) =>
      switch (value) {
        "EMPLOYMENT_TYPE_UNSPECIFIED" => .employmentTypeUnspecified,
        "FULL_TIME" => .fullTime,
        "PART_TIME" => .partTime,
        "CONTRACTOR" => .contractor,
        "CONTRACT_TO_HIRE" => .contractToHire,
        "TEMPORARY" => .temporary,
        "INTERN" => .intern,
        "VOLUNTEER" => .volunteer,
        "PER_DIEM" => .perDiem,
        "FLY_IN_FLY_OUT" => .flyInFlyOut,
        "OTHER_EMPLOYMENT_TYPE" => .otherEmploymentType,
        _ => throw ArgumentError(
          'Unknown JobEmploymentTypesItemJobsV4 value: $value',
        ),
      };
}
