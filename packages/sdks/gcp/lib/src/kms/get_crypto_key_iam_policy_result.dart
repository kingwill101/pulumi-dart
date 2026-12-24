// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCryptoKeyIamPolicy.
class const GetCryptoKeyIamPolicyResult({
  final String? cryptoKeyId,

  /// (Computed) The etag of the IAM policy.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Computed) The policy data
  final String? policyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cryptoKeyId': ?cryptoKeyId,
      'etag': ?etag,
      'id': ?id,
      'policyData': ?policyData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyId: pulumi.decodeOptional(
        map['cryptoKeyId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
    );
  }
}
