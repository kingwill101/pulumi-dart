// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_list_vendor_skus_credential_args_doc}
/// Arguments for listVendorSkusCredential.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_list_vendor_skus_credential_args_doc}
class const ListVendorSkusCredentialArgs({
  /// The name of the sku.
  required final pulumi.Input<String> skuName,

  /// The name of the vendor.
  required final pulumi.Input<String> vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'skuName': skuName, 'vendorName': vendorName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
    );
  }
}
