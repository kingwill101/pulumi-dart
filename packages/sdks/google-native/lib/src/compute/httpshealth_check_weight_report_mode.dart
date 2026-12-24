import 'package:pulumi/pulumi.dart' as pulumi;

/// Weight report mode. used for weighted Load Balancing.
enum HTTPSHealthCheckWeightReportMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disable("DISABLE"),
  dryRun("DRY_RUN"),
  enable("ENABLE");

  static HTTPSHealthCheckWeightReportMode fromValue(String value) =>
      switch (value) {
        "DISABLE" => .disable,
        "DRY_RUN" => .dryRun,
        "ENABLE" => .enable,
        _ => throw ArgumentError(
          'Unknown HTTPSHealthCheckWeightReportMode value: $value',
        ),
      };
}
