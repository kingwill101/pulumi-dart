// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolUpgradeSettingsBlueGreenSettingsAutoscaledRolloutPolicy({
  /// Time in seconds to wait after cordoning the blue pool before draining the nodes.
  final pulumi.Input<String?>? waitForDrainDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'waitForDrainDuration': ?waitForDrainDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      waitForDrainDuration: pulumi.decodeOptionalInput(
        map['waitForDrainDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
