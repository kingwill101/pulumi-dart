// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// scale settings for AML Compute
class ScaleSettingsResponse {
  /// Max number of nodes to use
  final pulumi.Input<int> maxNodeCount;

  /// Min number of nodes to use
  final pulumi.Input<int?>? minNodeCount;

  /// Node Idle Time before scaling down amlCompute. This string needs to be in the RFC Format.
  final pulumi.Input<String?>? nodeIdleTimeBeforeScaleDown;

  /// Creates a new [ScaleSettingsResponse].
  /// [maxNodeCount] Max number of nodes to use
  /// [minNodeCount] Min number of nodes to use
  /// [nodeIdleTimeBeforeScaleDown] Node Idle Time before scaling down amlCompute. This string needs to be in the RFC Format.
  new({
    required this.maxNodeCount,
    pulumi.Input<int?>? minNodeCount,
    this.nodeIdleTimeBeforeScaleDown,
  }) : minNodeCount = minNodeCount ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': maxNodeCount,
      'minNodeCount': ?minNodeCount,
      'nodeIdleTimeBeforeScaleDown': ?nodeIdleTimeBeforeScaleDown,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeInt,
      ),
      nodeIdleTimeBeforeScaleDown: pulumi.decodeOptionalInput(
        map['nodeIdleTimeBeforeScaleDown'],
        pulumi.decodeString,
      ),
    );
  }
}
