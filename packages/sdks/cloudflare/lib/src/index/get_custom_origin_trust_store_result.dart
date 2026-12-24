// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_origin_trust_store_filter.dart';

/// Result data returned by getCustomOriginTrustStore.
class const GetCustomOriginTrustStoreResult({
  /// The root CA certificate in PEM format. Only root CA certificates are accepted; intermediate and leaf certificates are not supported.
  final String? certificate,

  /// Certificate identifier tag.
  final String? customOriginTrustStoreId,

  /// When the certificate expires.
  final String? expiresOn,
  final GetCustomOriginTrustStoreFilter? filter,

  /// Certificate identifier tag.
  final String? id,

  /// The certificate authority that issued the certificate.
  final String? issuer,

  /// The type of hash used for the certificate.
  final String? signature,

  /// Status of the zone's custom SSL.
  /// Available values: "initializing", "pending*deployment", "active", "pending*deletion", "deleted", "expired".
  final String? status,

  /// When the certificate was last modified. Only returned when uploading a certificate.
  final String? updatedAt,

  /// When the certificate was uploaded to Cloudflare.
  final String? uploadedOn,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'customOriginTrustStoreId': ?customOriginTrustStoreId,
      'expiresOn': ?expiresOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'issuer': ?issuer,
      'signature': ?signature,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'uploadedOn': ?uploadedOn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      customOriginTrustStoreId: pulumi.decodeOptional(
        map['customOriginTrustStoreId'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetCustomOriginTrustStoreFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      signature: pulumi.decodeOptional(map['signature'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptional(map['uploadedOn'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
