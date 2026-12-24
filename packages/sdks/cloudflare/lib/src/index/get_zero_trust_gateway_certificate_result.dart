// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustGatewayCertificate.
class const GetZeroTrustGatewayCertificateResult({
  /// Specify the Cloudflare account identifier.
  final String? accountId,

  /// Indicate the read-only deployment status of the certificate on Cloudflare's edge. Gateway TLS interception can use certificates in the 'available' (previously called 'active') state.
  /// Available values: "pending*deployment", "available", "pending*deletion", "inactive".
  final String? bindingStatus,

  /// Provide the CA certificate (read-only).
  final String? certificate,

  /// Identify the certificate with a UUID.
  final String? certificateId,
  final String? createdAt,
  final String? expiresOn,

  /// Provide the SHA256 fingerprint of the certificate (read-only).
  final String? fingerprint,

  /// Identify the certificate with a UUID.
  final String? id,

  /// Indicate whether Gateway TLS interception uses this certificate (read-only). You cannot set this value directly. To configure interception, use the Gateway configuration setting named `certificate` (read-only).
  final bool? inUse,

  /// Indicate the organization that issued the certificate (read-only).
  final String? issuerOrg,

  /// Provide the entire issuer field of the certificate (read-only).
  final String? issuerRaw,

  /// Indicate the read-only Data Localization Suite region the certificate authority's key material is pinned to. This corresponds to one of the regions selected for the account via the account region setting (`GET`/`PUT /accounts/{account_id}/zerotrust/region`). Omitted for certificates that were created without a region.
  final String? region,

  /// Indicate the read-only certificate type, BYO-PKI (custom) or Gateway-managed.
  /// Available values: "custom", "gatewayManaged".
  final String? type,
  final String? updatedAt,
  final String? uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bindingStatus': ?bindingStatus,
      'certificate': ?certificate,
      'certificateId': ?certificateId,
      'createdAt': ?createdAt,
      'expiresOn': ?expiresOn,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'inUse': ?inUse,
      'issuerOrg': ?issuerOrg,
      'issuerRaw': ?issuerRaw,
      'region': ?region,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'uploadedOn': ?uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bindingStatus: pulumi.decodeOptional(
        map['bindingStatus'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inUse: pulumi.decodeOptional(map['inUse'], pulumi.decodeBool),
      issuerOrg: pulumi.decodeOptional(map['issuerOrg'], pulumi.decodeString),
      issuerRaw: pulumi.decodeOptional(map['issuerRaw'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uploadedOn: pulumi.decodeOptional(map['uploadedOn'], pulumi.decodeString),
    );
  }
}
