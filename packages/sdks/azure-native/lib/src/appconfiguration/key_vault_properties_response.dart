// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings concerning key vault encryption for a configuration store.
class const KeyVaultPropertiesResponse({
  /// The client id of the identity which will be used to access key vault.
  final pulumi.Input<String?>? identityClientId,

  /// The URI of the key vault key used to encrypt data.
  final pulumi.Input<String?>? keyIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'keyIdentifier': ?keyIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      keyIdentifier: pulumi.decodeOptionalInput(
        map['keyIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
