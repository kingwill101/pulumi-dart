// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerTrustCertificate.
class const GetServerTrustCertificateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The certificate name
  final String? certificateName,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// The certificate public blob
  final String? publicBlob,

  /// The certificate thumbprint
  final String? thumbprint,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'certificateName': ?certificateName,
      'id': ?id,
      'name': ?name,
      'publicBlob': ?publicBlob,
      'thumbprint': ?thumbprint,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptional(
        map['certificateName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicBlob: pulumi.decodeOptional(map['publicBlob'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
