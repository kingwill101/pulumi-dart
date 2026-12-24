// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewayCertificatesResult({
  /// Indicate the read-only deployment status of the certificate on Cloudflare's edge. Gateway TLS interception can use certificates in the 'available' (previously called 'active') state.
  /// Available values: "pending*deployment", "available", "pending*deletion", "inactive".
  required final pulumi.Input<String> bindingStatus,

  /// Provide the CA certificate (read-only).
  required final pulumi.Input<String> certificate,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> expiresOn,

  /// Provide the SHA256 fingerprint of the certificate (read-only).
  required final pulumi.Input<String> fingerprint,

  /// Identify the certificate with a UUID.
  required final pulumi.Input<String> id,

  /// Indicate whether Gateway TLS interception uses this certificate (read-only). You cannot set this value directly. To configure interception, use the Gateway configuration setting named `certificate` (read-only).
  required final pulumi.Input<bool> inUse,

  /// Indicate the organization that issued the certificate (read-only).
  required final pulumi.Input<String> issuerOrg,

  /// Provide the entire issuer field of the certificate (read-only).
  required final pulumi.Input<String> issuerRaw,

  /// Indicate the read-only Data Localization Suite region the certificate authority's key material is pinned to. This corresponds to one of the regions selected for the account via the account region setting (`GET`/`PUT /accounts/{account_id}/zerotrust/region`). Omitted for certificates that were created without a region.
  required final pulumi.Input<String> region,

  /// Indicate the read-only certificate type, BYO-PKI (custom) or Gateway-managed.
  /// Available values: "custom", "gatewayManaged".
  required final pulumi.Input<String> type,
  required final pulumi.Input<String> updatedAt,
  required final pulumi.Input<String> uploadedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingStatus': bindingStatus,
      'certificate': certificate,
      'createdAt': createdAt,
      'expiresOn': expiresOn,
      'fingerprint': fingerprint,
      'id': id,
      'inUse': inUse,
      'issuerOrg': issuerOrg,
      'issuerRaw': issuerRaw,
      'region': region,
      'type': type,
      'updatedAt': updatedAt,
      'uploadedOn': uploadedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingStatus: pulumi.decodeInput(
        map['bindingStatus'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      inUse: pulumi.decodeInput(map['inUse'], pulumi.decodeBool),
      issuerOrg: pulumi.decodeInput(map['issuerOrg'], pulumi.decodeString),
      issuerRaw: pulumi.decodeInput(map['issuerRaw'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uploadedOn: pulumi.decodeInput(map['uploadedOn'], pulumi.decodeString),
    );
  }
}
