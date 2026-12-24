// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesGuestAccelerator({
  /// Optional. The number of the guest accelerator cards exposed to this instance.
  final pulumi.Input<int?>? acceleratorCount,

  /// Optional. Full or partial URL of the accelerator type resource.
  final pulumi.Input<String?>? acceleratorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': ?acceleratorCount,
      'acceleratorType': ?acceleratorType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalInput(
        map['acceleratorCount'],
        pulumi.decodeInt,
      ),
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
    );
  }
}
