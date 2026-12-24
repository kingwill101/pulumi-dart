import 'package:pulumi/pulumi.dart' as pulumi;

/// Rollup test status of multiple steps that were run with the same configuration as a group.
enum PrimaryStepRollUp(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unset("unset"),
  success("success"),
  failure("failure"),
  inconclusive("inconclusive"),
  skipped("skipped"),
  flaky("flaky");

  static PrimaryStepRollUp fromValue(String value) => switch (value) {
    "unset" => .unset,
    "success" => .success,
    "failure" => .failure,
    "inconclusive" => .inconclusive,
    "skipped" => .skipped,
    "flaky" => .flaky,
    _ => throw ArgumentError('Unknown PrimaryStepRollUp value: $value'),
  };
}
