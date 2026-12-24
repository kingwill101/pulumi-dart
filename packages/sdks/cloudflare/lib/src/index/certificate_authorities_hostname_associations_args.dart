// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_certificate_authorities_hostname_associations_certificate_authorities_hostname_associations_args_doc}
/// The set of arguments for CertificateAuthoritiesHostnameAssociations.
/// {@endtemplate}
/// {@macro pulumi_index_certificate_authorities_hostname_associations_certificate_authorities_hostname_associations_args_doc}
class const CertificateAuthoritiesHostnameAssociationsArgs({
  /// Unordered set of hostnames. Hostnames are stored as lowercase punycode.
  final pulumi.Input<List<String>?>? hostnames,

  /// The UUID for a certificate that was uploaded to the mTLS Certificate Management endpoint. If no mtls*certificate*id is given, the hostnames will be associated to your active Cloudflare Managed CA.
  final pulumi.Input<String?>? mtlsCertificateId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostnames': ?hostnames,
      'mtlsCertificateId': ?mtlsCertificateId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostnames: pulumi.decodeOptionalInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mtlsCertificateId: pulumi.decodeOptionalInput(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
