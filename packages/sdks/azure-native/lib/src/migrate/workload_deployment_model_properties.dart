// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_instance_model_properties.dart';

/// Workload deployment model properties.
class const WorkloadDeploymentModelProperties({
  /// Workload deployment model custom properties.
  final pulumi.Input<dynamic>? customProperties,

  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or sets the deployment target platform.
  final pulumi.Input<dynamic>? targetPlatform,

  /// Workload instance model properties.
  final pulumi.Input<WorkloadInstanceModelProperties?>?
  workloadInstanceProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'displayName': ?displayName,
      'targetPlatform': ?targetPlatform,
      'workloadInstanceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadInstanceModelProperties,
            Map<String, dynamic>
          >(workloadInstanceProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      targetPlatform: pulumi.decodeOptionalInput(
        map['targetPlatform'],
        (value) => value,
      ),
      workloadInstanceProperties: pulumi.decodeOptionalObjectInput(
        map['workloadInstanceProperties'],
        WorkloadInstanceModelProperties.fromMap,
      ),
    );
  }
}
