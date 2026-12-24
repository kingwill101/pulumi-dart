import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the state of virtual network rule.
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProvisioning("Provisioning"),
  valueDeprovisioning("Deprovisioning"),
  valueSucceeded("Succeeded"),
  valueFailed("Failed"),
  valueNetworkSourceDeleted("NetworkSourceDeleted");

  static State fromValue(String value) => switch (value) {
    "Provisioning" => .valueProvisioning,
    "Deprovisioning" => .valueDeprovisioning,
    "Succeeded" => .valueSucceeded,
    "Failed" => .valueFailed,
    "NetworkSourceDeleted" => .valueNetworkSourceDeleted,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
