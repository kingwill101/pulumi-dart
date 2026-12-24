// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_vendor_sku_preview_args_doc}
/// The set of arguments for VendorSkuPreview.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_vendor_sku_preview_args_doc}
class const VendorSkuPreviewArgs({
  /// Preview subscription ID.
  final pulumi.Input<String?>? previewSubscription,

  /// The name of the vendor sku.
  required final pulumi.Input<String> skuName,

  /// The name of the vendor.
  required final pulumi.Input<String> vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'previewSubscription': ?previewSubscription,
      'skuName': skuName,
      'vendorName': vendorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      previewSubscription: pulumi.decodeOptionalInput(
        map['previewSubscription'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
    );
  }
}
