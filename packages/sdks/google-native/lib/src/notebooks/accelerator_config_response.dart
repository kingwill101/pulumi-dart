// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of a hardware accelerator. Note that not all combinations of `type` and `core_count` are valid. See [GPUs on Compute Engine](https://cloud.google.com/compute/docs/gpus/#gpus-list) to find a valid combination. TPUs are not supported.
class const AcceleratorConfigResponse({
  /// Count of cores of this accelerator.
  required final pulumi.Input<String> coreCount,

  /// Type of this accelerator.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'coreCount': coreCount, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreCount: pulumi.decodeInput(map['coreCount'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
