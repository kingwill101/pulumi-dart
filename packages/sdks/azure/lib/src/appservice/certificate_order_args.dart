// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_certificate_order_certificate_order_args_doc}
/// The set of arguments for CertificateOrder.
/// {@endtemplate}
/// {@macro pulumi_appservice_certificate_order_certificate_order_args_doc}
class const CertificateOrderArgs({
  /// true if the certificate should be automatically renewed when it expires; otherwise, false. Defaults to `true`.
  final pulumi.Input<bool?>? autoRenew,

  /// Last CSR that was created for this order.
  final pulumi.Input<String?>? csr,

  /// The Distinguished Name for the App Service Certificate Order.
  ///
  /// &gt; **Note:** Either `csr` or `distinguishedName` must be set - but not both.
  final pulumi.Input<String?>? distinguishedName,

  /// Certificate key size. Defaults to `2048`.
  final pulumi.Input<int?>? keySize,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created. Currently the only valid value is `global`.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Certificate product type, such as `Standard` or `WildCard`. Defaults to `Standard`.
  final pulumi.Input<String?>? productType,

  /// The name of the resource group in which to create the certificate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// (Optional) A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Duration in years (must be between `1` and `3`). Defaults to `1`.
  final pulumi.Input<int?>? validityInYears,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'csr': ?csr,
      'distinguishedName': ?distinguishedName,
      'keySize': ?keySize,
      'location': ?location,
      'name': ?name,
      'productType': ?productType,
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
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      distinguishedName: pulumi.decodeOptionalInput(
        map['distinguishedName'],
        pulumi.decodeString,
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
