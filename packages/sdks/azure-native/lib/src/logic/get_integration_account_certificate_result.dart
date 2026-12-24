// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference_response.dart';

/// Result data returned by getIntegrationAccountCertificate.
class const GetIntegrationAccountCertificateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The changed time.
  final String? changedTime,

  /// The created time.
  final String? createdTime,

  /// The resource id.
  final String? id,

  /// The key details in the key vault.
  final KeyVaultKeyReferenceResponse? key,

  /// The resource location.
  final String? location,

  /// The metadata.
  final dynamic metadata,

  /// Gets the resource name.
  final String? name,

  /// The public certificate.
  final String? publicCertificate,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'createdTime': ?createdTime,
      'id': ?id,
      'key': ?key?.toMap(),
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'publicCertificate': ?publicCertificate,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      key: pulumi.decodeNullableObject(
        map['key'],
        KeyVaultKeyReferenceResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicCertificate: pulumi.decodeOptional(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
