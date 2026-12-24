// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_certificate_pack_certificate_pack_args_doc}
/// The set of arguments for CertificatePack.
/// {@endtemplate}
/// {@macro pulumi_index_certificate_pack_certificate_pack_args_doc}
class const CertificatePackArgs({
  /// Certificate Authority selected for the order.  For information on any certificate authority specific details or restrictions [see this page for more details](https://developers.cloudflare.com/ssl/reference/certificate-authorities).
  /// Available values: "google", "lets*encrypt", "ssl*com".
  required final pulumi.Input<String> certificateAuthority,

  /// Whether or not to add Cloudflare Branding for the order.  This will add a subdomain of sni.cloudflaressl.com as the Common Name if set to true.
  final pulumi.Input<bool?>? cloudflareBranding,

  /// Comma separated list of valid host names for the certificate packs. Must contain the zone apex, may not contain more than 50 hosts, and may not be empty.
  final pulumi.Input<List<String>?>? hosts,

  /// Type of certificate pack.
  /// Available values: "advanced".
  required final pulumi.Input<String> type,

  /// Validation Method selected for the order.
  /// Available values: "txt", "http", "email".
  required final pulumi.Input<String> validationMethod,

  /// Validity Days selected for the order.
  /// Available values: 14, 30, 90, 365.
  required final pulumi.Input<int> validityDays,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': certificateAuthority,
      'cloudflareBranding': ?cloudflareBranding,
      'hosts': ?hosts,
      'type': type,
      'validationMethod': validationMethod,
      'validityDays': validityDays,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      cloudflareBranding: pulumi.decodeOptionalInput(
        map['cloudflareBranding'],
        pulumi.decodeBool,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      validationMethod: pulumi.decodeInput(
        map['validationMethod'],
        pulumi.decodeString,
      ),
      validityDays: pulumi.decodeInput(map['validityDays'], pulumi.decodeInt),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
