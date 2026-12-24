import 'package:pulumi/pulumi.dart' as pulumi;

/// The employer's company size.
enum CompanySizeJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  companySizeUnspecified("COMPANY_SIZE_UNSPECIFIED"),
  mini("MINI"),
  small("SMALL"),
  smedium("SMEDIUM"),
  medium("MEDIUM"),
  big("BIG"),
  bigger("BIGGER"),
  giant("GIANT");

  static CompanySizeJobsV4 fromValue(String value) => switch (value) {
    "COMPANY_SIZE_UNSPECIFIED" => .companySizeUnspecified,
    "MINI" => .mini,
    "SMALL" => .small,
    "SMEDIUM" => .smedium,
    "MEDIUM" => .medium,
    "BIG" => .big,
    "BIGGER" => .bigger,
    "GIANT" => .giant,
    _ => throw ArgumentError('Unknown CompanySizeJobsV4 value: $value'),
  };
}
