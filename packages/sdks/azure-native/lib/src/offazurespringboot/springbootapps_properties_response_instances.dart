// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringbootappsPropertiesResponseInstances({
  /// The instance count of this app instance
  final pulumi.Input<int?>? instanceCount,

  /// The jvm heap memory allocated of this app instance
  final pulumi.Input<int?>? jvmMemoryInMB,

  /// The machine ARM resource Id of this app instance
  required final pulumi.Input<String> machineArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'jvmMemoryInMB': ?jvmMemoryInMB,
      'machineArmId': machineArmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      jvmMemoryInMB: pulumi.decodeOptionalInput(
        map['jvmMemoryInMB'],
        pulumi.decodeInt,
      ),
      machineArmId: pulumi.decodeInput(
        map['machineArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
