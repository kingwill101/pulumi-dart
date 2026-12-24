// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The container group encryption properties.
class const EncryptionPropertiesResponse({
  /// The keyvault managed identity.
  final pulumi.Input<String?>? identity,

  /// The encryption key name.
  required final pulumi.Input<String> keyName,

  /// The encryption key version.
  required final pulumi.Input<String> keyVersion,

  /// The keyvault base url.
  required final pulumi.Input<String> vaultBaseUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'keyName': keyName,
      'keyVersion': keyVersion,
      'vaultBaseUrl': vaultBaseUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVersion: pulumi.decodeInput(map['keyVersion'], pulumi.decodeString),
      vaultBaseUrl: pulumi.decodeInput(
        map['vaultBaseUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
