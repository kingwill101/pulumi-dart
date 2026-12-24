// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_timeouts.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// Unique ID of the operation associated with deployment.
  final pulumi.Input<String?>? operationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the App Runner service to start the deployment for.
  final pulumi.Input<String?>? serviceArn,

  /// Current status of the App Runner service deployment.
  final pulumi.Input<String?>? status,
  final pulumi.Input<DeploymentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationId': ?operationId,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DeploymentTimeouts.fromMap,
      ),
    );
  }
}
