// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the elasticity profile.
class const StandbyVirtualMachinePoolElasticityProfileResponse({
  /// Specifies the maximum number of virtual machines in the standby virtual machine pool.
  required final pulumi.Input<double> maxReadyCapacity,

  /// Specifies the desired minimum number of virtual machines in the standby virtual machine pool. MinReadyCapacity cannot exceed MaxReadyCapacity.
  final pulumi.Input<double?>? minReadyCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReadyCapacity': maxReadyCapacity,
      'minReadyCapacity': ?minReadyCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReadyCapacity: pulumi.decodeInput(
        map['maxReadyCapacity'],
        pulumi.decodeNumber,
      ),
      minReadyCapacity: pulumi.decodeOptionalInput(
        map['minReadyCapacity'],
        pulumi.decodeNumber,
      ),
    );
  }
}
