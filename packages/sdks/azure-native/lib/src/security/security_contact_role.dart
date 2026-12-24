import 'package:pulumi/pulumi.dart' as pulumi;

/// A possible role to configure sending security notification alerts to
enum SecurityContactRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accountAdmin("AccountAdmin"),
  serviceAdmin("ServiceAdmin"),
  owner("Owner"),
  contributor("Contributor");

  static SecurityContactRole fromValue(String value) => switch (value) {
    "AccountAdmin" => .accountAdmin,
    "ServiceAdmin" => .serviceAdmin,
    "Owner" => .owner,
    "Contributor" => .contributor,
    _ => throw ArgumentError('Unknown SecurityContactRole value: $value'),
  };
}
