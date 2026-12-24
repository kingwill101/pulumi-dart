import 'package:pulumi/pulumi.dart' as pulumi;

/// Network access of the key vault. Network access of key vault. The possible values are `Public` and `Private`. `Public` means the key vault allows public access from all networks. `Private` means the key vault disables public access and enables private link. The default value is `Public`.
enum KeyVaultNetworkAccessTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublic("Public"),
  valuePrivate("Private");

  static KeyVaultNetworkAccessTypes fromValue(String value) => switch (value) {
    "Public" => .valuePublic,
    "Private" => .valuePrivate,
    _ => throw ArgumentError(
      'Unknown KeyVaultNetworkAccessTypes value: $value',
    ),
  };
}
