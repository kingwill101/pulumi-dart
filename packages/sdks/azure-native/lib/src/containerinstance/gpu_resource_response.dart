// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The GPU resource.
class const GpuResourceResponse({
  /// The count of the GPU resource.
  required final pulumi.Input<int> count,

  /// The SKU of the GPU resource.
  required final pulumi.Input<String> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'sku': sku};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
    );
  }
}
