// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificateAuthoritiesHostnameAssociations.
class const GetCertificateAuthoritiesHostnameAssociationsResult({
  /// Hostnames are returned in lowercase punycode, in no particular order. Null when there are no associations.
  final List<String>? hostnames,

  /// Identifier.
  final String? id,

  /// The UUID to match against for a certificate that was uploaded to the mTLS Certificate Management endpoint. If no mtls*certificate*id is given, the results will be the hostnames associated to your active Cloudflare Managed CA.
  final String? mtlsCertificateId,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostnames': ?hostnames,
      'id': ?id,
      'mtlsCertificateId': ?mtlsCertificateId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostnames: pulumi.decodeOptional(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mtlsCertificateId: pulumi.decodeOptional(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
