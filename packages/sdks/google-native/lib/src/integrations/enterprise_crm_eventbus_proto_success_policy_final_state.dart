import 'package:pulumi/pulumi.dart' as pulumi;

/// State to which the execution snapshot status will be set if the task succeeds.
enum EnterpriseCrmEventbusProtoSuccessPolicyFinalState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  succeeded("SUCCEEDED"),
  suspended("SUSPENDED");

  static EnterpriseCrmEventbusProtoSuccessPolicyFinalState fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "SUCCEEDED" => .succeeded,
    "SUSPENDED" => .suspended,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoSuccessPolicyFinalState value: $value',
    ),
  };
}
