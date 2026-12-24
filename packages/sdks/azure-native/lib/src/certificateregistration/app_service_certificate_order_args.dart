// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_certificate.dart';
import 'certificate_product_type.dart';

/// {@template pulumi_certificateregistration_app_service_certificate_order_args_doc}
/// The set of arguments for AppServiceCertificateOrder.
/// {@endtemplate}
/// {@macro pulumi_certificateregistration_app_service_certificate_order_args_doc}
class AppServiceCertificateOrderArgs {
  /// &lt;code&gt;true&lt;/code&gt; if the certificate should be automatically renewed when it expires; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? autoRenew;

  /// Name of the certificate order.
  final pulumi.Input<String?>? certificateOrderName;

  /// State of the Key Vault secret.
  final pulumi.Input<Map<String, AppServiceCertificate>?>? certificates;

  /// Last CSR that was created for this order.
  final pulumi.Input<String?>? csr;

  /// Certificate distinguished name.
  final pulumi.Input<String?>? distinguishedName;

  /// Certificate key size.
  final pulumi.Input<int?>? keySize;

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final pulumi.Input<String?>? kind;

  /// Resource Location.
  final pulumi.Input<String?>? location;

  /// Certificate product type.
  final pulumi.Input<CertificateProductType> productType;

  /// Name of the resource group to which the resource belongs.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Duration in years (must be 1).
  final pulumi.Input<int?>? validityInYears;

  /// Creates a new [AppServiceCertificateOrderArgs].
  /// [autoRenew] &lt;code&gt;true&lt;/code&gt; if the certificate should be automatically renewed when it expires; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// [certificateOrderName] Name of the certificate order.
  /// [certificates] State of the Key Vault secret.
  /// [csr] Last CSR that was created for this order.
  /// [distinguishedName] Certificate distinguished name.
  /// [keySize] Certificate key size.
  /// [kind] Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  /// [location] Resource Location.
  /// [productType] Certificate product type.
  /// [resourceGroupName] Name of the resource group to which the resource belongs.
  /// [tags] Resource tags.
  /// [validityInYears] Duration in years (must be 1).
  new({
    pulumi.Input<bool?>? autoRenew,
    this.certificateOrderName,
    this.certificates,
    this.csr,
    this.distinguishedName,
    pulumi.Input<int?>? keySize,
    this.kind,
    this.location,
    required this.productType,
    required this.resourceGroupName,
    this.tags,
    pulumi.Input<int?>? validityInYears,
  }) : autoRenew = autoRenew ?? pulumi.Input.fromValue(true),
       keySize = keySize ?? pulumi.Input.fromValue(2048),
       validityInYears = validityInYears ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'certificateOrderName': ?certificateOrderName,
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, AppServiceCertificate>,
            Map<String, Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeMapValues<
                  AppServiceCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'csr': ?csr,
      'distinguishedName': ?distinguishedName,
      'keySize': ?keySize,
      'kind': ?kind,
      'location': ?location,
      'productType': pulumi.Input.mapInputValue<CertificateProductType, String>(
        productType,
        (value) => value.wireValue,
      ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'validityInYears': ?validityInYears,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      certificateOrderName: pulumi.decodeOptionalInput(
        map['certificateOrderName'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectMap(value, AppServiceCertificate.fromMap),
      ),
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      distinguishedName: pulumi.decodeOptionalInput(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      keySize: pulumi.decodeOptionalInput(map['keySize'], pulumi.decodeInt),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      productType: pulumi.decodeEnumInput(
        map['productType'],
        CertificateProductType.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
