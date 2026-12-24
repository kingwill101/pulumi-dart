// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetSuspendedState({
  /// Whether scale in by a target tracking scaling policy or a step scaling policy is suspended. Default is `false`.
  final pulumi.Input<bool?>? dynamicScalingInSuspended,

  /// Whether scale out by a target tracking scaling policy or a step scaling policy is suspended. Default is `false`.
  final pulumi.Input<bool?>? dynamicScalingOutSuspended,

  /// Whether scheduled scaling is suspended. Default is `false`.
  final pulumi.Input<bool?>? scheduledScalingSuspended,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicScalingInSuspended': ?dynamicScalingInSuspended,
      'dynamicScalingOutSuspended': ?dynamicScalingOutSuspended,
      'scheduledScalingSuspended': ?scheduledScalingSuspended,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicScalingInSuspended: pulumi.decodeOptionalInput(
        map['dynamicScalingInSuspended'],
        pulumi.decodeBool,
      ),
      dynamicScalingOutSuspended: pulumi.decodeOptionalInput(
        map['dynamicScalingOutSuspended'],
        pulumi.decodeBool,
      ),
      scheduledScalingSuspended: pulumi.decodeOptionalInput(
        map['scheduledScalingSuspended'],
        pulumi.decodeBool,
      ),
    );
  }
}
