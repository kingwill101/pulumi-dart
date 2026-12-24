// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentGroupBlueGreenDeploymentConfigDeploymentReadyOption({
  /// When to reroute traffic from an original environment to a replacement environment in a blue/green deployment.
  /// * `CONTINUE_DEPLOYMENT`: Register new instances with the load balancer immediately after the new application revision is installed on the instances in the replacement environment.
  /// * `STOP_DEPLOYMENT`: Do not register new instances with load balancer unless traffic is rerouted manually. If traffic is not rerouted manually before the end of the specified wait period, the deployment status is changed to Stopped.
  final pulumi.Input<String?>? actionOnTimeout,

  /// The number of minutes to wait before the status of a blue/green deployment changed to Stopped if rerouting is not started manually. Applies only to the `STOP_DEPLOYMENT` option for `actionOnTimeout`.
  final pulumi.Input<int?>? waitTimeInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionOnTimeout': ?actionOnTimeout,
      'waitTimeInMinutes': ?waitTimeInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionOnTimeout: pulumi.decodeOptionalInput(
        map['actionOnTimeout'],
        pulumi.decodeString,
      ),
      waitTimeInMinutes: pulumi.decodeOptionalInput(
        map['waitTimeInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
