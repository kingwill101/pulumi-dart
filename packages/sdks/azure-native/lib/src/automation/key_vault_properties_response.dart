// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings concerning key vault encryption for a configuration store.
class const KeyVaultPropertiesResponse({
  /// The name of key used to encrypt data.
  final pulumi.Input<String?>? keyName,

  /// The key version of the key used to encrypt data.
  final pulumi.Input<String?>? keyVersion,

  /// The URI of the key vault key used to encrypt data.
  final pulumi.Input<String?>? keyvaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVersion': ?keyVersion,
      'keyvaultUri': ?keyvaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      keyvaultUri: pulumi.decodeOptionalInput(
        map['keyvaultUri'],
        pulumi.decodeString,
      ),
    );
  }
}
