// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedLoginBrandingAsset({
  /// Image file, in Base64-encoded binary.
  final pulumi.Input<String?>? bytes,

  /// Category that the image corresponds to. See [AWS documentation](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_AssetType.html#CognitoUserPools-Type-AssetType-Category) for valid values.
  required final pulumi.Input<String> category,

  /// Display-mode target of the asset. Valid values: `LIGHT`, `DARK`, `DYNAMIC`.
  required final pulumi.Input<String> colorMode,
  required final pulumi.Input<String> extension,

  /// Asset ID.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytes': ?bytes,
      'category': category,
      'colorMode': colorMode,
      'extension': extension,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytes: pulumi.decodeOptionalInput(map['bytes'], pulumi.decodeString),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      colorMode: pulumi.decodeInput(map['colorMode'], pulumi.decodeString),
      extension: pulumi.decodeInput(map['extension'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
