// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_order_certificate.dart';

/// Input properties used for looking up and filtering CertificateOrder resources.
class const CertificateOrderState({
  /// Reasons why App Service Certificate is not renewable at the current moment.
  final pulumi.Input<List<String>?>? appServiceCertificateNotRenewableReasons,

  /// true if the certificate should be automatically renewed when it expires; otherwise, false. Defaults to `true`.
  final pulumi.Input<bool?>? autoRenew,

  /// State of the Key Vault secret. A `certificates` block as defined below.
  final pulumi.Input<List<CertificateOrderCertificate>?>? certificates,

  /// Last CSR that was created for this order.
  final pulumi.Input<String?>? csr,

  /// The Distinguished Name for the App Service Certificate Order.
  ///
  /// &gt; **Note:** Either `csr` or `distinguishedName` must be set - but not both.
  final pulumi.Input<String?>? distinguishedName,

  /// Domain verification token.
  final pulumi.Input<String?>? domainVerificationToken,

  /// Certificate expiration time.
  final pulumi.Input<String?>? expirationTime,

  /// Certificate thumbprint intermediate certificate.
  final pulumi.Input<String?>? intermediateThumbprint,

  /// Whether the private key is external or not.
  final pulumi.Input<bool?>? isPrivateKeyExternal,

  /// Certificate key size. Defaults to `2048`.
  final pulumi.Input<int?>? keySize,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created. Currently the only valid value is `global`.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Certificate product type, such as `Standard` or `WildCard`. Defaults to `Standard`.
  final pulumi.Input<String?>? productType,

  /// The name of the resource group in which to create the certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Certificate thumbprint for root certificate.
  final pulumi.Input<String?>? rootThumbprint,

  /// Certificate thumbprint for signed certificate.
  final pulumi.Input<String?>? signedCertificateThumbprint,

  /// Current order status.
  final pulumi.Input<String?>? status,

  /// (Optional) A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Duration in years (must be between `1` and `3`). Defaults to `1`.
  final pulumi.Input<int?>? validityInYears,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceCertificateNotRenewableReasons':
          ?appServiceCertificateNotRenewableReasons,
      'autoRenew': ?autoRenew,
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateOrderCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateOrderCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'csr': ?csr,
      'distinguishedName': ?distinguishedName,
      'domainVerificationToken': ?domainVerificationToken,
      'expirationTime': ?expirationTime,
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
      appServiceCertificateNotRenewableReasons: pulumi.decodeOptionalInput(
        map['appServiceCertificateNotRenewableReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateOrderCertificate.fromMap),
      ),
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      distinguishedName: pulumi.decodeOptionalInput(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      domainVerificationToken: pulumi.decodeOptionalInput(
        map['domainVerificationToken'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      intermediateThumbprint: pulumi.decodeOptionalInput(
        map['intermediateThumbprint'],
        pulumi.decodeString,
      ),
      isPrivateKeyExternal: pulumi.decodeOptionalInput(
        map['isPrivateKeyExternal'],
        pulumi.decodeBool,
      ),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeInt),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rootThumbprint: pulumi.decodeOptionalInput(
        map['rootThumbprint'],
        pulumi.decodeString,
      ),
      signedCertificateThumbprint: pulumi.decodeOptionalInput(
        map['signedCertificateThumbprint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validityInYears: pulumi.decodeOptionalInput(
        map['validityInYears'],
        pulumi.decodeInt,
      ),
    );
  }
}
