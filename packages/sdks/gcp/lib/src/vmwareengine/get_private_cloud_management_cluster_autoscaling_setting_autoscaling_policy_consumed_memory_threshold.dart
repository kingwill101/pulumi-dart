// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyConsumedMemoryThreshold({
  /// The utilization triggering the scale-in operation in percent.
  required final pulumi.Input<int> scaleIn,

  /// The utilization triggering the scale-out operation in percent.
  required final pulumi.Input<int> scaleOut,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scaleIn': scaleIn, 'scaleOut': scaleOut};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleIn: pulumi.decodeInput(map['scaleIn'], pulumi.decodeInt),
      scaleOut: pulumi.decodeInput(map['scaleOut'], pulumi.decodeInt),
    );
  }
}
