import 'package:pulumi/pulumi.dart' as pulumi;

/// The categories of resource that is at risk when the assessment is unhealthy
enum Categories(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCompute("Compute"),
  valueNetworking("Networking"),
  valueData("Data"),
  valueIdentityAndAccess("IdentityAndAccess"),
  valueIoT("IoT");

  static Categories fromValue(String value) => switch (value) {
    "Compute" => .valueCompute,
    "Networking" => .valueNetworking,
    "Data" => .valueData,
    "IdentityAndAccess" => .valueIdentityAndAccess,
    "IoT" => .valueIoT,
    _ => throw ArgumentError('Unknown Categories value: $value'),
  };
}
