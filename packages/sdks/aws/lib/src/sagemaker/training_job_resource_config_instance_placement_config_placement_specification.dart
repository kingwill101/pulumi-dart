// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobResourceConfigInstancePlacementConfigPlacementSpecification({
  /// Number of instances in the placement.
  final pulumi.Input<int?>? instanceCount,

  /// Ultra server ID for the placement.
  final pulumi.Input<String?>? ultraServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'ultraServerId': ?ultraServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      ultraServerId: pulumi.decodeOptionalInput(
        map['ultraServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
