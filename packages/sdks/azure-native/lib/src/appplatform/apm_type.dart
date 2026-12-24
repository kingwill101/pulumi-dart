import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of application performance monitoring
enum ApmType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApplicationInsights("ApplicationInsights"),
  valueAppDynamics("AppDynamics"),
  valueDynatrace("Dynatrace"),
  valueNewRelic("NewRelic"),
  valueElasticAPM("ElasticAPM");

  static ApmType fromValue(String value) => switch (value) {
    "ApplicationInsights" => .valueApplicationInsights,
    "AppDynamics" => .valueAppDynamics,
    "Dynatrace" => .valueDynatrace,
    "NewRelic" => .valueNewRelic,
    "ElasticAPM" => .valueElasticAPM,
    _ => throw ArgumentError('Unknown ApmType value: $value'),
  };
}
