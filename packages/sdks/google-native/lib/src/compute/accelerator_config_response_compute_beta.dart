// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A specification of the type and number of accelerator cards attached to the instance.
class const AcceleratorConfigResponseComputeBeta({
  /// The number of the guest accelerator cards exposed to this instance.
  required final pulumi.Input<int> acceleratorCount,

  /// Full or partial URL of the accelerator type resource to attach to this instance. For example: projects/my-project/zones/us-central1-c/acceleratorTypes/nvidia-tesla-p100 If you are creating an instance template, specify only the accelerator name. See GPUs on Compute Engine for a full list of accelerator types.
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
