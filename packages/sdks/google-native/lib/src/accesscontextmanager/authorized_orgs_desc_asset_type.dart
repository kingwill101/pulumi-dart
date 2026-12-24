import 'package:pulumi/pulumi.dart' as pulumi;

/// The asset type of this authorized orgs desc. Valid values are `ASSET_TYPE_DEVICE`, and `ASSET_TYPE_CREDENTIAL_STRENGTH`.
enum AuthorizedOrgsDescAssetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  assetTypeUnspecified("ASSET_TYPE_UNSPECIFIED"),
  assetTypeDevice("ASSET_TYPE_DEVICE"),
  assetTypeCredentialStrength("ASSET_TYPE_CREDENTIAL_STRENGTH");

  static AuthorizedOrgsDescAssetType fromValue(String value) => switch (value) {
    "ASSET_TYPE_UNSPECIFIED" => .assetTypeUnspecified,
    "ASSET_TYPE_DEVICE" => .assetTypeDevice,
    "ASSET_TYPE_CREDENTIAL_STRENGTH" => .assetTypeCredentialStrength,
    _ => throw ArgumentError(
      'Unknown AuthorizedOrgsDescAssetType value: $value',
    ),
  };
}
