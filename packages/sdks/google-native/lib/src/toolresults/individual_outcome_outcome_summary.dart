import 'package:pulumi/pulumi.dart' as pulumi;

enum IndividualOutcomeOutcomeSummary(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unset("unset"),
  success("success"),
  failure("failure"),
  inconclusive("inconclusive"),
  skipped("skipped"),
  flaky("flaky");

  static IndividualOutcomeOutcomeSummary fromValue(String value) =>
      switch (value) {
        "unset" => .unset,
        "success" => .success,
        "failure" => .failure,
        "inconclusive" => .inconclusive,
        "skipped" => .skipped,
        "flaky" => .flaky,
        _ => throw ArgumentError(
          'Unknown IndividualOutcomeOutcomeSummary value: $value',
        ),
      };
}
