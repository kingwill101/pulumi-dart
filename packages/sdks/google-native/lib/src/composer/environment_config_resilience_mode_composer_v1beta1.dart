import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Resilience mode of the Cloud Composer Environment. This field is supported for Cloud Composer environments in versions composer-2.2.0-airflow-*.*.* and newer.
enum EnvironmentConfigResilienceModeComposerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  resilienceModeUnspecified("RESILIENCE_MODE_UNSPECIFIED"),
  highResilience("HIGH_RESILIENCE");

  static EnvironmentConfigResilienceModeComposerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "RESILIENCE_MODE_UNSPECIFIED" => .resilienceModeUnspecified,
    "HIGH_RESILIENCE" => .highResilience,
    _ => throw ArgumentError(
      'Unknown EnvironmentConfigResilienceModeComposerV1beta1 value: $value',
    ),
  };
}
