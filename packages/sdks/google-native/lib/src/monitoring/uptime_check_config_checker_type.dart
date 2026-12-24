import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of checkers to use to execute the Uptime check.
enum UptimeCheckConfigCheckerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  checkerTypeUnspecified("CHECKER_TYPE_UNSPECIFIED"),
  staticIpCheckers("STATIC_IP_CHECKERS"),
  vpcCheckers("VPC_CHECKERS");

  static UptimeCheckConfigCheckerType fromValue(String value) =>
      switch (value) {
        "CHECKER_TYPE_UNSPECIFIED" => .checkerTypeUnspecified,
        "STATIC_IP_CHECKERS" => .staticIpCheckers,
        "VPC_CHECKERS" => .vpcCheckers,
        _ => throw ArgumentError(
          'Unknown UptimeCheckConfigCheckerType value: $value',
        ),
      };
}
