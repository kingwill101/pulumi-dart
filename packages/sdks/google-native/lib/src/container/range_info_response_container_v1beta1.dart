// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RangeInfo contains the range name and the range utilization by this cluster.
class const RangeInfoResponseContainerV1beta1({
  /// [Output only] Name of a range.
  required final pulumi.Input<String> rangeName,

  /// [Output only] The utilization of the range.
  required final pulumi.Input<double> utilization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rangeName': rangeName,
      'utilization': utilization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rangeName: pulumi.decodeInput(map['rangeName'], pulumi.decodeString),
      utilization: pulumi.decodeInput(map['utilization'], pulumi.decodeNumber),
    );
  }
}
