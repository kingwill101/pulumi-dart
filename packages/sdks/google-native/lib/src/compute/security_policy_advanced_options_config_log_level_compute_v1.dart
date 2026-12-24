import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyAdvancedOptionsConfigLogLevelComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  normal("NORMAL"),
  verbose("VERBOSE");

  static SecurityPolicyAdvancedOptionsConfigLogLevelComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "NORMAL" => .normal,
    "VERBOSE" => .verbose,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyAdvancedOptionsConfigLogLevelComputeV1 value: $value',
    ),
  };
}
