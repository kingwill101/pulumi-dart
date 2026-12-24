import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameter indicating how the health check should behave if this package fails staging
enum FailHealthCheckOnStagingFailure(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnhealthy("Unhealthy"),
  valueNeedsAssistance("NeedsAssistance"),
  valueDoNotFail("DoNotFail");

  static FailHealthCheckOnStagingFailure fromValue(String value) =>
      switch (value) {
        "Unhealthy" => .valueUnhealthy,
        "NeedsAssistance" => .valueNeedsAssistance,
        "DoNotFail" => .valueDoNotFail,
        _ => throw ArgumentError(
          'Unknown FailHealthCheckOnStagingFailure value: $value',
        ),
      };
}
