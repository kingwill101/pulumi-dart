import 'package:pulumi/pulumi.dart' as pulumi;

/// The plan for this commitment, which determines duration and discount rate. The currently supported plans are TWELVE_MONTH (1 year), and THIRTY_SIX_MONTH (3 years).
enum RegionCommitmentPlanComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  invalid("INVALID"),
  thirtySixMonth("THIRTY_SIX_MONTH"),
  twelveMonth("TWELVE_MONTH");

  static RegionCommitmentPlanComputeBeta fromValue(String value) =>
      switch (value) {
        "INVALID" => .invalid,
        "THIRTY_SIX_MONTH" => .thirtySixMonth,
        "TWELVE_MONTH" => .twelveMonth,
        _ => throw ArgumentError(
          'Unknown RegionCommitmentPlanComputeBeta value: $value',
        ),
      };
}
