import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyAdvancedOptionsConfigLogLevelComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  normal("NORMAL"),
  verbose("VERBOSE");

  static SecurityPolicyAdvancedOptionsConfigLogLevelComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "NORMAL" => .normal,
    "VERBOSE" => .verbose,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyAdvancedOptionsConfigLogLevelComputeBeta value: $value',
    ),
  };
}
