import 'package:pulumi/pulumi.dart' as pulumi;

/// Programmatic code for the status of the assessment
enum AssessmentStatusCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHealthy("Healthy"),
  valueUnhealthy("Unhealthy"),
  valueNotApplicable("NotApplicable");

  static AssessmentStatusCode fromValue(String value) => switch (value) {
    "Healthy" => .valueHealthy,
    "Unhealthy" => .valueUnhealthy,
    "NotApplicable" => .valueNotApplicable,
    _ => throw ArgumentError('Unknown AssessmentStatusCode value: $value'),
  };
}
