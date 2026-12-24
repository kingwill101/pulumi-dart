// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceGroupManagerStandbyPolicy({
  /// Specifies the number of seconds that the MIG should wait to suspend or stop a VM after that VM was created. The initial delay gives the initialization script the time to prepare your VM for a quick scale out. The value of initial delay must be between 0 and 3600 seconds. The default value is 0.
  required final pulumi.Input<int> initialDelaySec,

  /// Defines how a MIG resumes or starts VMs from a standby pool when the group scales out. The default mode is "MANUAL".
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'initialDelaySec': initialDelaySec, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialDelaySec: pulumi.decodeInput(
        map['initialDelaySec'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
