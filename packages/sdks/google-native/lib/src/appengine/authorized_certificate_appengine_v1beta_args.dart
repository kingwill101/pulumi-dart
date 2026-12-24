// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_raw_data_appengine_v1beta.dart';

/// {@template pulumi_appengine_v1beta_authorized_certificate_appengine_v1beta_args_doc}
/// The set of arguments for AuthorizedCertificate.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1beta_authorized_certificate_appengine_v1beta_args_doc}
class const AuthorizedCertificateAppengineV1betaArgs({
  required final pulumi.Input<String> appId,

  /// The SSL certificate serving the AuthorizedCertificate resource. This must be obtained independently from a certificate authority.
  final pulumi.Input<CertificateRawDataAppengineV1beta?>? certificateRawData,

  /// The user-specified display name of the certificate. This is not guaranteed to be unique. Example: My Certificate.
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'certificateRawData':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateRawDataAppengineV1beta,
            Map<String, dynamic>
          >(certificateRawData, (value) => value.toMap()),
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      certificateRawData: pulumi.decodeOptionalObjectInput(
        map['certificateRawData'],
        CertificateRawDataAppengineV1beta.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}
