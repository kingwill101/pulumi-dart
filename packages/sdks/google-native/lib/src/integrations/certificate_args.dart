// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_certificate_status.dart';
import 'google_cloud_integrations_v1alpha_client_certificate.dart';

/// {@template pulumi_integrations_v1alpha_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_certificate_args_doc}
class const CertificateArgs({
  /// Status of the certificate
  final pulumi.Input<CertificateCertificateStatus?>? certificateStatus,

  /// Immutable. Credential id that will be used to register with trawler INTERNAL_ONLY
  final pulumi.Input<String?>? credentialId,

  /// Description of the certificate
  final pulumi.Input<String?>? description,

  /// Name of the certificate
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,

  /// Input only. Raw client certificate which would be registered with trawler
  final pulumi.Input<GoogleCloudIntegrationsV1alphaClientCertificate?>?
  rawCertificate,

  /// Immutable. Requestor ID to be used to register certificate with trawler
  final pulumi.Input<String?>? requestorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStatus':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateCertificateStatus,
            String
          >(certificateStatus, (value) => value.wireValue),
      'credentialId': ?credentialId,
      'description': ?description,
      'displayName': displayName,
      'location': ?location,
      'productId': productId,
      'project': ?project,
      'rawCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaClientCertificate,
            Map<String, dynamic>
          >(rawCertificate, (value) => value.toMap()),
      'requestorId': ?requestorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStatus: pulumi.decodeEnumOptionalInput(
        map['certificateStatus'],
        CertificateCertificateStatus.fromValue,
      ),
      credentialId: pulumi.decodeOptionalInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rawCertificate: pulumi.decodeOptionalObjectInput(
        map['rawCertificate'],
        GoogleCloudIntegrationsV1alphaClientCertificate.fromMap,
      ),
      requestorId: pulumi.decodeOptionalInput(
        map['requestorId'],
        pulumi.decodeString,
      ),
    );
  }
}
