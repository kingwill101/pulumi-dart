// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_custom_domain_status.dart';

/// Result data returned by getR2CustomDomain.
class const GetR2CustomDomainResult({
  /// Cloudflare account ID that owns the R2 resource.
  final String? accountId,

  /// Name of the bucket.
  final String? bucketName,

  /// An allowlist of ciphers for TLS termination. These ciphers must be in the BoringSSL format.
  final List<String>? ciphers,

  /// Name of the custom domain.
  final String? domain,

  /// Whether this bucket is publicly accessible at the specified custom domain.
  final bool? enabled,

  /// Minimum TLS Version the custom domain will accept for incoming connections. If not set, defaults to 1.0.
  /// Available values: "1.0", "1.1", "1.2", "1.3".
  final String? minTls,
  final GetR2CustomDomainStatus? status,

  /// Zone ID of the custom domain resides in.
  final String? zoneId,

  /// Zone that the custom domain resides in.
  final String? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'ciphers': ?ciphers,
      'domain': ?domain,
      'enabled': ?enabled,
      'minTls': ?minTls,
      'status': ?status?.toMap(),
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      ciphers: pulumi.decodeOptional(
        map['ciphers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      minTls: pulumi.decodeOptional(map['minTls'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        GetR2CustomDomainStatus.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptional(map['zoneName'], pulumi.decodeString),
    );
  }
}
