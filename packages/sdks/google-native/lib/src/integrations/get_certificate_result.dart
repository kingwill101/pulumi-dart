// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_client_certificate_response.dart';

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// Status of the certificate
  final String? certificateStatus,

  /// Immutable. Credential id that will be used to register with trawler INTERNAL_ONLY
  final String? credentialId,

  /// Description of the certificate
  final String? description,

  /// Name of the certificate
  final String? displayName,

  /// Auto generated primary key
  final String? name,

  /// Input only. Raw client certificate which would be registered with trawler
  final GoogleCloudIntegrationsV1alphaClientCertificateResponse? rawCertificate,

  /// Immutable. Requestor ID to be used to register certificate with trawler
  final String? requestorId,

  /// The timestamp after which certificate will expire
  final String? validEndTime,

  /// The timestamp after which certificate will be valid
  final String? validStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStatus': ?certificateStatus,
      'credentialId': ?credentialId,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'rawCertificate': ?rawCertificate?.toMap(),
      'requestorId': ?requestorId,
      'validEndTime': ?validEndTime,
      'validStartTime': ?validStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStatus: pulumi.decodeOptional(
        map['certificateStatus'],
        pulumi.decodeString,
      ),
      credentialId: pulumi.decodeOptional(
        map['credentialId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rawCertificate: pulumi.decodeNullableObject(
        map['rawCertificate'],
        GoogleCloudIntegrationsV1alphaClientCertificateResponse.fromMap,
      ),
      requestorId: pulumi.decodeOptional(
        map['requestorId'],
        pulumi.decodeString,
      ),
      validEndTime: pulumi.decodeOptional(
        map['validEndTime'],
        pulumi.decodeString,
      ),
      validStartTime: pulumi.decodeOptional(
        map['validStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
