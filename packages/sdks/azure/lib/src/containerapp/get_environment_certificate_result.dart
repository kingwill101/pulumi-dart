// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvironmentCertificate.
class const GetEnvironmentCertificateResult({
  final String? containerAppEnvironmentId,

  /// The expiration date for the Certificate.
  final String? expirationDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The date of issue for the Certificate.
  final String? issueDate,

  /// The Certificate Issuer.
  final String? issuer,
  final String? name,

  /// The Subject Name for the Certificate.
  final String? subjectName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The Thumbprint of the Certificate.
  final String? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': ?containerAppEnvironmentId,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'issueDate': ?issueDate,
      'issuer': ?issuer,
      'name': ?name,
      'subjectName': ?subjectName,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeOptional(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issueDate: pulumi.decodeOptional(map['issueDate'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      subjectName: pulumi.decodeOptional(
        map['subjectName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
    );
  }
}
