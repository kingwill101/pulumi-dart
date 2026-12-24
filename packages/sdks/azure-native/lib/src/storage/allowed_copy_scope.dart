import 'package:pulumi/pulumi.dart' as pulumi;

/// Restrict copy to and from Storage Accounts within an AAD tenant or with Private Links to the same VNet.
enum AllowedCopyScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrivateLink("PrivateLink"),
  valueAAD("AAD");

  static AllowedCopyScope fromValue(String value) => switch (value) {
    "PrivateLink" => .valuePrivateLink,
    "AAD" => .valueAAD,
    _ => throw ArgumentError('Unknown AllowedCopyScope value: $value'),
  };
}
