// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentGroupBlueGreenDeploymentConfigTerminateBlueInstancesOnDeploymentSuccess({
  /// The action to take on instances in the original environment after a successful blue/green deployment.
  /// * `TERMINATE`: Instances are terminated after a specified wait time.
  /// * `KEEP_ALIVE`: Instances are left running after they are deregistered from the load balancer and removed from the deployment group.
  final pulumi.Input<String?>? action,

  /// The number of minutes to wait after a successful blue/green deployment before terminating instances from the original environment.
  final pulumi.Input<int?>? terminationWaitTimeInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'terminationWaitTimeInMinutes': ?terminationWaitTimeInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      terminationWaitTimeInMinutes: pulumi.decodeOptionalInput(
        map['terminationWaitTimeInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
