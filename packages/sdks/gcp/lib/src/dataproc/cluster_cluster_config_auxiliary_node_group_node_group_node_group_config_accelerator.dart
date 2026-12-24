// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfigAccelerator({
  /// The number of the accelerator cards of this type exposed to this instance. Often restricted to one of `1`, `2`, `4`, or `8`.
  ///
  ///
  /// - - -
  required final pulumi.Input<int> acceleratorCount,

  /// The short name of the accelerator type to expose to this instance. For example, `nvidia-tesla-k80`.
  required final pulumi.Input<String> acceleratorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': acceleratorCount,
      'acceleratorType': acceleratorType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
    );
  }
}
