import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyAdvancedOptionsConfigLogLevel(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  normal("NORMAL"),
  verbose("VERBOSE");

  static SecurityPolicyAdvancedOptionsConfigLogLevel fromValue(String value) =>
      switch (value) {
        "NORMAL" => .normal,
        "VERBOSE" => .verbose,
        _ => throw ArgumentError(
          'Unknown SecurityPolicyAdvancedOptionsConfigLogLevel value: $value',
        ),
      };
}
