// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the key vault.
class const KeyVaultPropertiesResponse({
  /// The name of the key vault key.
  final pulumi.Input<String?>? keyName,

  /// The Uri of the key vault.
  final pulumi.Input<String?>? keyVaultUri,

  /// The version of the key vault key.
  final pulumi.Input<String?>? keyVersion,

  /// The user assigned identity (ARM resource id) that has access to the key.
  final pulumi.Input<String?>? userIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
      'userIdentity': ?userIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      userIdentity: pulumi.decodeOptionalInput(
        map['userIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
