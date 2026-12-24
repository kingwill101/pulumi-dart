import 'package:pulumi/pulumi.dart' as pulumi;

/// Provision states for FluidRelay RP
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueCanceled("Canceled");

  static ProvisioningState fromValue(String value) => switch (value) {
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "Canceled" => .valueCanceled,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
