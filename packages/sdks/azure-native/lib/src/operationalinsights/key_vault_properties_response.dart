// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The key vault properties.
class const KeyVaultPropertiesResponse({
  /// The name of the key associated with the Log Analytics cluster.
  final pulumi.Input<String?>? keyName,

  /// Selected key minimum required size.
  final pulumi.Input<int?>? keyRsaSize,

  /// The Key Vault uri which holds they key associated with the Log Analytics cluster.
  final pulumi.Input<String?>? keyVaultUri,

  /// The version of the key associated with the Log Analytics cluster.
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyRsaSize': ?keyRsaSize,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyRsaSize: pulumi.decodeOptionalInput(
        map['keyRsaSize'],
        pulumi.decodeInt,
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
