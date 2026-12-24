import 'package:pulumi/pulumi.dart' as pulumi;

/// Buildpack Binding Type
enum BindingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApplicationInsights("ApplicationInsights"),
  valueApacheSkyWalking("ApacheSkyWalking"),
  valueAppDynamics("AppDynamics"),
  valueDynatrace("Dynatrace"),
  valueNewRelic("NewRelic"),
  valueElasticAPM("ElasticAPM"),
  valueCACertificates("CACertificates");

  static BindingType fromValue(String value) => switch (value) {
    "ApplicationInsights" => .valueApplicationInsights,
    "ApacheSkyWalking" => .valueApacheSkyWalking,
    "AppDynamics" => .valueAppDynamics,
    "Dynatrace" => .valueDynatrace,
    "NewRelic" => .valueNewRelic,
    "ElasticAPM" => .valueElasticAPM,
    "CACertificates" => .valueCACertificates,
    _ => throw ArgumentError('Unknown BindingType value: $value'),
  };
}
