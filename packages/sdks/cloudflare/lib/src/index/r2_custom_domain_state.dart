// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_custom_domain_status.dart';

/// Input properties used for looking up and filtering R2CustomDomain resources.
class const R2CustomDomainState({
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String?>? accountId,

  /// Name of the bucket.
  final pulumi.Input<String?>? bucketName,

  /// An allowlist of ciphers for TLS termination. These ciphers must be in the BoringSSL format.
  final pulumi.Input<List<String>?>? ciphers,

  /// Name of the custom domain to be added.
  final pulumi.Input<String?>? domain,

  /// Whether to enable public bucket access at the custom domain. If undefined, the domain will be enabled.
  final pulumi.Input<bool?>? enabled,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,

  /// Minimum TLS Version the custom domain will accept for incoming connections. If not set, defaults to 1.0.
  /// Available values: "1.0", "1.1", "1.2", "1.3".
  final pulumi.Input<String?>? minTls,
  final pulumi.Input<R2CustomDomainStatus?>? status,

  /// Zone ID of the custom domain.
  final pulumi.Input<String?>? zoneId,

  /// Zone that the custom domain resides in.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'ciphers': ?ciphers,
      'domain': ?domain,
      'enabled': ?enabled,
      'jurisdiction': ?jurisdiction,
      'minTls': ?minTls,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            R2CustomDomainStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'zoneId': ?zoneId,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      ciphers: pulumi.decodeOptionalInput(
        map['ciphers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      minTls: pulumi.decodeOptionalInput(map['minTls'], pulumi.decodeString),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        R2CustomDomainStatus.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
    );
  }
}
