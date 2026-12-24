import 'package:pulumi/pulumi.dart' as pulumi;

/// The simplest way to interpret a result. Required
enum OutcomeSummary(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unset("unset"),
  success("success"),
  failure("failure"),
  inconclusive("inconclusive"),
  skipped("skipped"),
  flaky("flaky");

  static OutcomeSummary fromValue(String value) => switch (value) {
    "unset" => .unset,
    "success" => .success,
    "failure" => .failure,
    "inconclusive" => .inconclusive,
    "skipped" => .skipped,
    "flaky" => .flaky,
    _ => throw ArgumentError('Unknown OutcomeSummary value: $value'),
  };
}
