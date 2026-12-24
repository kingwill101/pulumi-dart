// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressRouteCircuitSku({
  /// The billing mode for bandwidth. Possible values are `MeteredData` or `UnlimitedData`.
  ///
  /// &gt; **Note:** You can migrate from `MeteredData` to `UnlimitedData`, but not the other way around.
  required final pulumi.Input<String> family,

  /// The service tier. Possible values are `Basic`, `Local`, `Standard` or `Premium`.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'family': family, 'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
