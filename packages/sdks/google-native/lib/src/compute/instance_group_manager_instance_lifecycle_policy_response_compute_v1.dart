// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerInstanceLifecyclePolicyResponseComputeV1({
  /// A bit indicating whether to forcefully apply the group's latest configuration when repairing a VM. Valid options are: - NO (default): If configuration updates are available, they are not forcefully applied during repair. Instead, configuration updates are applied according to the group's update policy. - YES: If configuration updates are available, they are applied during repair.
  required final pulumi.Input<String> forceUpdateOnRepair,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'forceUpdateOnRepair': forceUpdateOnRepair};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceUpdateOnRepair: pulumi.decodeInput(
        map['forceUpdateOnRepair'],
        pulumi.decodeString,
      ),
    );
  }
}
