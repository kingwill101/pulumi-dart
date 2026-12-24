// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// The expiration date for the certificate.
  final String? expirationDate,

  /// The friendly name of the certificate.
  final String? friendlyName,

  /// List of host names the certificate applies to.
  final List<String>? hostNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The issue date for the certificate.
  final String? issueDate,

  /// The name of the certificate issuer.
  final String? issuer,
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The subject name of the certificate.
  final String? subjectName,
  final Map<String, String>? tags,

  /// The thumbprint for the certificate.
  final String? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': ?expirationDate,
      'friendlyName': ?friendlyName,
      'hostNames': ?hostNames,
      'id': ?id,
      'issueDate': ?issueDate,
      'issuer': ?issuer,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'subjectName': ?subjectName,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptional(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issueDate: pulumi.decodeOptional(map['issueDate'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
