import 'package:pulumi/pulumi.dart' as pulumi;

/// The default value is BatchManaged
enum IPAddressProvisioningType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  batchManaged("BatchManaged"),
  userManaged("UserManaged"),
  noPublicIPAddresses("NoPublicIPAddresses");

  static IPAddressProvisioningType fromValue(String value) => switch (value) {
    "BatchManaged" => .batchManaged,
    "UserManaged" => .userManaged,
    "NoPublicIPAddresses" => .noPublicIPAddresses,
    _ => throw ArgumentError('Unknown IPAddressProvisioningType value: $value'),
  };
}
