// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSizesSizeGpuInfoVram({
  /// The amount of VRAM available to the GPU.
  required final pulumi.Input<int> amount,

  /// The unit of measurement for the VRAM amount.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'amount': amount, 'unit': unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeInt),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
