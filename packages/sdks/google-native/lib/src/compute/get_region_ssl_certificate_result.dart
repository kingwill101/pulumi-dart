// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_certificate_managed_ssl_certificate_response.dart';
import 'ssl_certificate_self_managed_ssl_certificate_response.dart';

/// Result data returned by getRegionSslCertificate.
class const GetRegionSslCertificateResult({
  /// A value read into memory from a certificate file. The certificate file must be in PEM format. The certificate chain must be no greater than 5 certs long. The chain must include at least one intermediate cert.
  final String? certificate,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Expire time of the certificate. RFC3339
  final String? expireTime,

  /// Type of the resource. Always compute#sslCertificate for SSL certificates.
  final String? kind,

  /// Configuration and status of a managed SSL certificate.
  final SslCertificateManagedSslCertificateResponse? managed,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// A value read into memory from a write-only private key file. The private key file must be in PEM format. For security, only insert requests include this field.
  final String? privateKey,

  /// URL of the region where the regional SSL Certificate resides. This field is not applicable to global SSL Certificate.
  final String? region,

  /// [Output only] Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Configuration and status of a self-managed SSL certificate.
  final SslCertificateSelfManagedSslCertificateResponse? selfManaged,

  /// Domains associated with the certificate via Subject Alternative Name.
  final List<String>? subjectAlternativeNames,

  /// (Optional) Specifies the type of SSL certificate, either "SELF_MANAGED" or "MANAGED". If not specified, the certificate is self-managed and the fields certificate and private_key are used.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'expireTime': ?expireTime,
      'kind': ?kind,
      'managed': ?managed?.toMap(),
      'name': ?name,
      'privateKey': ?privateKey,
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'selfManaged': ?selfManaged?.toMap(),
      'subjectAlternativeNames': ?subjectAlternativeNames,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      managed: pulumi.decodeNullableObject(
        map['managed'],
        SslCertificateManagedSslCertificateResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateKey: pulumi.decodeOptional(map['privateKey'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      selfManaged: pulumi.decodeNullableObject(
        map['selfManaged'],
        SslCertificateSelfManagedSslCertificateResponse.fromMap,
      ),
      subjectAlternativeNames: pulumi.decodeOptional(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
