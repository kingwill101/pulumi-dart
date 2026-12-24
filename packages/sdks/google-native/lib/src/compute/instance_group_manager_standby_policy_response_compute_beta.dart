// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerStandbyPolicyResponseComputeBeta({
  required final pulumi.Input<int> initialDelaySec,

  /// Defines behaviour of using instances from standby pool to resize MIG.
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
