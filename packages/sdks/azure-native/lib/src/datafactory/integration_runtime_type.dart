import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of integration runtime.
enum IntegrationRuntimeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  selfHosted("SelfHosted");

  static IntegrationRuntimeType fromValue(String value) => switch (value) {
    "Managed" => .managed,
    "SelfHosted" => .selfHosted,
    _ => throw ArgumentError('Unknown IntegrationRuntimeType value: $value'),
  };
}
