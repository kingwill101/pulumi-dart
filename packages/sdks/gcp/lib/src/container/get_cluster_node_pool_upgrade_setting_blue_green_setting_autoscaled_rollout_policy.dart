// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolUpgradeSettingBlueGreenSettingAutoscaledRolloutPolicy({
  /// Time in seconds to wait after cordoning the blue pool before draining the nodes.
  required final pulumi.Input<String> waitForDrainDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'waitForDrainDuration': waitForDrainDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      waitForDrainDuration: pulumi.decodeInput(
        map['waitForDrainDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
