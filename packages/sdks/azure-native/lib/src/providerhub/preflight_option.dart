import 'package:pulumi/pulumi.dart' as pulumi;

enum PreflightOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  continueDeploymentOnFailure("ContinueDeploymentOnFailure"),
  defaultValidationOnly("DefaultValidationOnly");

  static PreflightOption fromValue(String value) => switch (value) {
    "None" => .none,
    "ContinueDeploymentOnFailure" => .continueDeploymentOnFailure,
    "DefaultValidationOnly" => .defaultValidationOnly,
    _ => throw ArgumentError('Unknown PreflightOption value: $value'),
  };
}
