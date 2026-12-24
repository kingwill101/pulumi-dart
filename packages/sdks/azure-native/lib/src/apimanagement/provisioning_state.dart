import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state.
enum ProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreated("created");

  static ProvisioningState fromValue(String value) => switch (value) {
    "created" => .valueCreated,
    _ => throw ArgumentError('Unknown ProvisioningState value: $value'),
  };
}
