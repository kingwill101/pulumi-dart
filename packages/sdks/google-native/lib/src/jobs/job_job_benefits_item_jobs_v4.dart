import 'package:pulumi/pulumi.dart' as pulumi;

enum JobJobBenefitsItemJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jobBenefitUnspecified("JOB_BENEFIT_UNSPECIFIED"),
  childCare("CHILD_CARE"),
  dental("DENTAL"),
  domesticPartner("DOMESTIC_PARTNER"),
  flexibleHours("FLEXIBLE_HOURS"),
  medical("MEDICAL"),
  lifeInsurance("LIFE_INSURANCE"),
  parentalLeave("PARENTAL_LEAVE"),
  retirementPlan("RETIREMENT_PLAN"),
  sickDays("SICK_DAYS"),
  vacation("VACATION"),
  vision("VISION");

  static JobJobBenefitsItemJobsV4 fromValue(String value) => switch (value) {
    "JOB_BENEFIT_UNSPECIFIED" => .jobBenefitUnspecified,
    "CHILD_CARE" => .childCare,
    "DENTAL" => .dental,
    "DOMESTIC_PARTNER" => .domesticPartner,
    "FLEXIBLE_HOURS" => .flexibleHours,
    "MEDICAL" => .medical,
    "LIFE_INSURANCE" => .lifeInsurance,
    "PARENTAL_LEAVE" => .parentalLeave,
    "RETIREMENT_PLAN" => .retirementPlan,
    "SICK_DAYS" => .sickDays,
    "VACATION" => .vacation,
    "VISION" => .vision,
    _ => throw ArgumentError('Unknown JobJobBenefitsItemJobsV4 value: $value'),
  };
}
