// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeBeta({
  /// A bit indicating if all of the group's per-instance configurations (listed in the output of a listPerInstanceConfigs API call) have status EFFECTIVE or there are no per-instance-configs.
  required final pulumi.Input<bool> allEffective,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allEffective': allEffective};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allEffective: pulumi.decodeInput(map['allEffective'], pulumi.decodeBool),
    );
  }
}
