import 'package:pulumi/pulumi.dart' as pulumi;

/// The validation level of the deployment stack
enum ValidationLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  template("Template"),
  provider("Provider"),
  providerNoRbac("ProviderNoRbac");

  static ValidationLevel fromValue(String value) => switch (value) {
    "Template" => .template,
    "Provider" => .provider,
    "ProviderNoRbac" => .providerNoRbac,
    _ => throw ArgumentError('Unknown ValidationLevel value: $value'),
  };
}
