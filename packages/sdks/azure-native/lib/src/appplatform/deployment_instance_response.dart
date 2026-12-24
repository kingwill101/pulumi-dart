// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment instance payload
class const DeploymentInstanceResponse({
  /// Discovery status of the deployment instance
  required final pulumi.Input<String> discoveryStatus,

  /// Name of the deployment instance
  required final pulumi.Input<String> name,

  /// Failed reason of the deployment instance
  required final pulumi.Input<String> reason,

  /// Start time of the deployment instance
  required final pulumi.Input<String> startTime,

  /// Status of the deployment instance
  required final pulumi.Input<String> status,

  /// Availability zone information of the deployment instance
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryStatus': discoveryStatus,
      'name': name,
      'reason': reason,
      'startTime': startTime,
      'status': status,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryStatus: pulumi.decodeInput(
        map['discoveryStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
