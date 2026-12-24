// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_vendor_sku_preview_args_doc}
/// Arguments for getVendorSkuPreview.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_vendor_sku_preview_args_doc}
class const GetVendorSkuPreviewArgs({
  /// Preview subscription ID.
  required final pulumi.Input<String> previewSubscription,

  /// The name of the vendor sku.
  required final pulumi.Input<String> skuName,

  /// The name of the vendor.
  required final pulumi.Input<String> vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'previewSubscription': previewSubscription,
      'skuName': skuName,
      'vendorName': vendorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      previewSubscription: pulumi.decodeInput(
        map['previewSubscription'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
    );
  }
}
