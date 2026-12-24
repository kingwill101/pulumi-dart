// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustGatewayCertificate resources.
class const ZeroTrustGatewayCertificateState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// Whether to activate the certificate on Cloudflare's edge. When true, the certificate will be activated. When false, the certificate will be deactivated at the edge. This is a Terraform-only field and does not appear in the API response. Monitor `bindingStatus` for the activation status. Once a certificate is activated, you may use the certificate to intercept traffic
  final pulumi.Input<bool?>? activate,

  /// Indicate the read-only deployment status of the certificate on Cloudflare's edge. Gateway TLS interception can use certificates in the 'available' (previously called 'active') state.
  /// Available values: "pending*deployment", "available", "pending*deletion", "inactive".
  final pulumi.Input<String?>? bindingStatus,

  /// Provide the CA certificate (read-only).
  final pulumi.Input<String?>? certificate,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? expiresOn,

  /// Provide the SHA256 fingerprint of the certificate (read-only).
  final pulumi.Input<String?>? fingerprint,

  /// Indicate whether Gateway TLS interception uses this certificate (read-only). You cannot set this value directly. To configure interception, use the Gateway configuration setting named `certificate` (read-only).
  final pulumi.Input<bool?>? inUse,

  /// Indicate the organization that issued the certificate (read-only).
  final pulumi.Input<String?>? issuerOrg,

  /// Provide the entire issuer field of the certificate (read-only).
  final pulumi.Input<String?>? issuerRaw,

  /// Pin the generated certificate authority's key material to one of the account's selected Data Localization Suite regions. **Important**: This field is only settable during certificate creation. Certificates become immutable after creation - use the `/activate` and `/deactivate` endpoints to manage certificate lifecycle.
  final pulumi.Input<String?>? region,

  /// Indicate the read-only certificate type, BYO-PKI (custom) or Gateway-managed.
  /// Available values: "custom", "gatewayManaged".
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? updatedAt,
  final pulumi.Input<String?>? uploadedOn,

  /// Sets the certificate validity period in days (range: 1-10,950 days / ~30 years). Defaults to 1,825 days (5 years). **Important**: This field is only settable during the certificate creation. Certificates becomes immutable after creation - use the `/activate` and `/deactivate` endpoints to manage certificate lifecycle.
  final pulumi.Input<int?>? validityPeriodDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'activate': ?activate,
      'bindingStatus': ?bindingStatus,
      'certificate': ?certificate,
      'createdAt': ?createdAt,
      'expiresOn': ?expiresOn,
      'fingerprint': ?fingerprint,
      'inUse': ?inUse,
      'issuerOrg': ?issuerOrg,
      'issuerRaw': ?issuerRaw,
      'region': ?region,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'uploadedOn': ?uploadedOn,
      'validityPeriodDays': ?validityPeriodDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      activate: pulumi.decodeOptionalInput(map['activate'], pulumi.decodeBool),
      bindingStatus: pulumi.decodeOptionalInput(
        map['bindingStatus'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      inUse: pulumi.decodeOptionalInput(map['inUse'], pulumi.decodeBool),
      issuerOrg: pulumi.decodeOptionalInput(
        map['issuerOrg'],
        pulumi.decodeString,
      ),
      issuerRaw: pulumi.decodeOptionalInput(
        map['issuerRaw'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uploadedOn: pulumi.decodeOptionalInput(
        map['uploadedOn'],
        pulumi.decodeString,
      ),
      validityPeriodDays: pulumi.decodeOptionalInput(
        map['validityPeriodDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
