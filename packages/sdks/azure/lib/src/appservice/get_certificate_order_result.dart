// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_order_certificate.dart';

/// Result data returned by getCertificateOrder.
class const GetCertificateOrderResult({
  /// Reasons why App Service Certificate is not renewable at the current moment.
  final List<String>? appServiceCertificateNotRenewableReasons,

  /// true if the certificate should be automatically renewed when it expires; otherwise, false.
  final bool? autoRenew,

  /// State of the Key Vault secret. A `certificates` block as defined below.
  final List<GetCertificateOrderCertificate>? certificates,

  /// Last CSR that was created for this order.
  final String? csr,

  /// The Distinguished Name for the App Service Certificate Order.
  final String? distinguishedName,

  /// Domain verification token.
  final String? domainVerificationToken,

  /// Certificate expiration time.
  final String? expirationTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Certificate thumbprint intermediate certificate.
  final String? intermediateThumbprint,

  /// Whether the private key is external or not.
  final bool? isPrivateKeyExternal,

  /// Certificate key size.
  final int? keySize,

  /// The Azure location where the App Service exists.
  final String? location,
  final String? name,

  /// Certificate product type, such as `Standard` or `WildCard`.
  final String? productType,
  final String? resourceGroupName,

  /// Certificate thumbprint for root certificate.
  final String? rootThumbprint,

  /// Certificate thumbprint for signed certificate.
  final String? signedCertificateThumbprint,

  /// Current order status.
  final String? status,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// Duration in years (must be between 1 and 3).
  final int? validityInYears,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceCertificateNotRenewableReasons':
          ?appServiceCertificateNotRenewableReasons,
      'autoRenew': ?autoRenew,
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificateOrderCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'csr': ?csr,
      'distinguishedName': ?distinguishedName,
      'domainVerificationToken': ?domainVerificationToken,
      'expirationTime': ?expirationTime,
      'id': ?id,
      'intermediateThumbprint': ?intermediateThumbprint,
      'isPrivateKeyExternal': ?isPrivateKeyExternal,
      'keySize': ?keySize,
      'location': ?location,
      'name': ?name,
      'productType': ?productType,
      'resourceGroupName': ?resourceGroupName,
      'rootThumbprint': ?rootThumbprint,
      'signedCertificateThumbprint': ?signedCertificateThumbprint,
      'status': ?status,
      'tags': ?tags,
      'validityInYears': ?validityInYears,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceCertificateNotRenewableReasons: pulumi.decodeOptional(
        map['appServiceCertificateNotRenewableReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoRenew: pulumi.decodeOptional(map['autoRenew'], pulumi.decodeBool),
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateOrderCertificate.fromMap,
        ),
      ),
      csr: pulumi.decodeOptional(map['csr'], pulumi.decodeString),
      distinguishedName: pulumi.decodeOptional(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      domainVerificationToken: pulumi.decodeOptional(
        map['domainVerificationToken'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      intermediateThumbprint: pulumi.decodeOptional(
        map['intermediateThumbprint'],
        pulumi.decodeString,
      ),
      isPrivateKeyExternal: pulumi.decodeOptional(
        map['isPrivateKeyExternal'],
        pulumi.decodeBool,
      ),
      keySize: pulumi.decodeOptional(map['keySize'], pulumi.decodeInt),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      productType: pulumi.decodeOptional(
        map['productType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rootThumbprint: pulumi.decodeOptional(
        map['rootThumbprint'],
        pulumi.decodeString,
      ),
      signedCertificateThumbprint: pulumi.decodeOptional(
        map['signedCertificateThumbprint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validityInYears: pulumi.decodeOptional(
        map['validityInYears'],
        pulumi.decodeInt,
      ),
    );
  }
}
