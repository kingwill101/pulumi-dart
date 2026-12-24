// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration and state of a Managed Certificate. Certificate Manager provisions and renews Managed Certificates automatically, for as long as it's authorized to do so.
class const ManagedCertificate({
  /// Immutable. Authorizations that will be used for performing domain authorization.
  final pulumi.Input<List<String>?>? dnsAuthorizations,

  /// Immutable. The domains for which a managed SSL certificate will be generated. Wildcard domains are only supported with DNS challenge resolution.
  final pulumi.Input<List<String>?>? domains,

  /// Immutable. The resource name for a CertificateIssuanceConfig used to configure private PKI certificates in the format `projects/*/locations/*/certificateIssuanceConfigs/*`. If this field is not set, the certificates will instead be publicly signed as documented at https://cloud.google.com/load-balancing/docs/ssl-certificates/google-managed-certs#caa.
  final pulumi.Input<String?>? issuanceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsAuthorizations': ?dnsAuthorizations,
      'domains': ?domains,
      'issuanceConfig': ?issuanceConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsAuthorizations: pulumi.decodeOptionalInput(
        map['dnsAuthorizations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      issuanceConfig: pulumi.decodeOptionalInput(
        map['issuanceConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
