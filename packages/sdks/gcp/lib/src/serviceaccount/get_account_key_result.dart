// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccountKey.
class const GetAccountKeyResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyAlgorithm,
  final String? name,

  /// The public key, base64 encoded
  final String? publicKey,
  final String? publicKeyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'keyAlgorithm': ?keyAlgorithm,
      'name': ?name,
      'publicKey': ?publicKey,
      'publicKeyType': ?publicKeyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyAlgorithm: pulumi.decodeOptional(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicKey: pulumi.decodeOptional(map['publicKey'], pulumi.decodeString),
      publicKeyType: pulumi.decodeOptional(
        map['publicKeyType'],
        pulumi.decodeString,
      ),
    );
  }
}
