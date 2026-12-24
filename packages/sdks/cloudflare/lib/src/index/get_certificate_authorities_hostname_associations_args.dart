// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_certificate_authorities_hostname_associations_get_certificate_authorities_hostname_associations_args_doc}
/// Arguments for getCertificateAuthoritiesHostnameAssociations.
/// {@endtemplate}
/// {@macro pulumi_index_get_certificate_authorities_hostname_associations_get_certificate_authorities_hostname_associations_args_doc}
class const GetCertificateAuthoritiesHostnameAssociationsArgs({
  /// The UUID to match against for a certificate that was uploaded to the mTLS Certificate Management endpoint. If no mtls*certificate*id is given, the results will be the hostnames associated to your active Cloudflare Managed CA.
  final pulumi.Input<String?>? mtlsCertificateId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mtlsCertificateId': ?mtlsCertificateId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mtlsCertificateId: pulumi.decodeOptionalInput(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
