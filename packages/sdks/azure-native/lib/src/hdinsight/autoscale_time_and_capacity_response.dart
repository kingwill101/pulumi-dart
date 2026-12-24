// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Time and capacity request parameters
class const AutoscaleTimeAndCapacityResponse({
  /// The maximum instance count of the cluster
  final pulumi.Input<int?>? maxInstanceCount,

  /// The minimum instance count of the cluster
  final pulumi.Input<int?>? minInstanceCount,

  /// 24-hour time in the form xx:xx
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInstanceCount': ?maxInstanceCount,
      'minInstanceCount': ?minInstanceCount,
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInstanceCount: pulumi.decodeOptionalInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
