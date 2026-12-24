// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKey.
class const GetKeyResult({
  /// The key status.
  final bool? disabled,

  /// Specifies the algorithm (and possibly key size) for the key.
  final String? keyAlgorithm,

  /// The key origin.
  final String? keyOrigin,

  /// The key type.
  final String? keyType,

  /// The resource name of the service account key in the following format `projects/{PROJECT_ID}/serviceAccounts/{ACCOUNT}/keys/{key}`.
  final String? name,

  /// The private key data. Only provided in `CreateServiceAccountKey` responses. Make sure to keep the private key data secure because it allows for the assertion of the service account identity. When base64 decoded, the private key data can be used to authenticate with Google API client libraries and with gcloud auth activate-service-account.
  final String? privateKeyData,

  /// The output format for the private key. Only provided in `CreateServiceAccountKey` responses, not in `GetServiceAccountKey` or `ListServiceAccountKey` responses. Google never exposes system-managed private keys, and never retains user-managed private keys.
  final String? privateKeyType,

  /// The public key data. Only provided in `GetServiceAccountKey` responses.
  final String? publicKeyData,

  /// The key can be used after this timestamp.
  final String? validAfterTime,

  /// The key can be used before this timestamp. For system-managed key pairs, this timestamp is the end time for the private key signing operation. The public key could still be used for verification for a few hours after this time.
  final String? validBeforeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'keyAlgorithm': ?keyAlgorithm,
      'keyOrigin': ?keyOrigin,
      'keyType': ?keyType,
      'name': ?name,
      'privateKeyData': ?privateKeyData,
      'privateKeyType': ?privateKeyType,
      'publicKeyData': ?publicKeyData,
      'validAfterTime': ?validAfterTime,
      'validBeforeTime': ?validBeforeTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      keyAlgorithm: pulumi.decodeOptional(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      keyOrigin: pulumi.decodeOptional(map['keyOrigin'], pulumi.decodeString),
      keyType: pulumi.decodeOptional(map['keyType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateKeyData: pulumi.decodeOptional(
        map['privateKeyData'],
        pulumi.decodeString,
      ),
      privateKeyType: pulumi.decodeOptional(
        map['privateKeyType'],
        pulumi.decodeString,
      ),
      publicKeyData: pulumi.decodeOptional(
        map['publicKeyData'],
        pulumi.decodeString,
      ),
      validAfterTime: pulumi.decodeOptional(
        map['validAfterTime'],
        pulumi.decodeString,
      ),
      validBeforeTime: pulumi.decodeOptional(
        map['validBeforeTime'],
        pulumi.decodeString,
      ),
    );
  }
}
