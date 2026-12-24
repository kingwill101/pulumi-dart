import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of integration runtime.
enum IntegrationRuntimeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManaged("Managed"),
  valueSelfHosted("SelfHosted");

  static IntegrationRuntimeType fromValue(String value) => switch (value) {
    "Managed" => .valueManaged,
    "SelfHosted" => .valueSelfHosted,
    _ => throw ArgumentError('Unknown IntegrationRuntimeType value: $value'),
  };
}
