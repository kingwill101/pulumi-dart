// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterAutoscalingAutoProvisioningDefaultsUpgradeSettingsBlueGreenSettingsStandardRolloutPolicy({
  /// Number of blue nodes to drain in a batch. Only one of the batchPercentage or batchNodeCount can be specified.
  final pulumi.Input<int?>? batchNodeCount,

  /// Percentage of the bool pool nodes to drain in a batch. The range of this field should be (0.0, 1.0). Only one of the batchPercentage or batchNodeCount can be specified.
  final pulumi.Input<double?>? batchPercentage,

  /// Soak time after each batch gets drained. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".`.
  final pulumi.Input<String?>? batchSoakDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchNodeCount': ?batchNodeCount,
      'batchPercentage': ?batchPercentage,
      'batchSoakDuration': ?batchSoakDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchNodeCount: pulumi.decodeOptionalInput(
        map['batchNodeCount'],
        pulumi.decodeInt,
      ),
      batchPercentage: pulumi.decodeOptionalInput(
        map['batchPercentage'],
        pulumi.decodeNumber,
      ),
      batchSoakDuration: pulumi.decodeOptionalInput(
        map['batchSoakDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
