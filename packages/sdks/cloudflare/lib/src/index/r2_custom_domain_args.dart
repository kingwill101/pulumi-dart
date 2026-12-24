// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_r2_custom_domain_r2_custom_domain_args_doc}
/// The set of arguments for R2CustomDomain.
/// {@endtemplate}
/// {@macro pulumi_index_r2_custom_domain_r2_custom_domain_args_doc}
class const R2CustomDomainArgs({
  /// Cloudflare account ID that owns the R2 resource.
  required final pulumi.Input<String> accountId,

  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// An allowlist of ciphers for TLS termination. These ciphers must be in the BoringSSL format.
  final pulumi.Input<List<String>?>? ciphers,

  /// Name of the custom domain to be added.
  required final pulumi.Input<String> domain,

  /// Whether to enable public bucket access at the custom domain. If undefined, the domain will be enabled.
  required final pulumi.Input<bool> enabled,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,

  /// Minimum TLS Version the custom domain will accept for incoming connections. If not set, defaults to 1.0.
  /// Available values: "1.0", "1.1", "1.2", "1.3".
  final pulumi.Input<String?>? minTls,

  /// Zone ID of the custom domain.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucketName': bucketName,
      'ciphers': ?ciphers,
      'domain': domain,
      'enabled': enabled,
      'jurisdiction': ?jurisdiction,
      'minTls': ?minTls,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      ciphers: pulumi.decodeOptionalInput(
        map['ciphers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      minTls: pulumi.decodeOptionalInput(map['minTls'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
