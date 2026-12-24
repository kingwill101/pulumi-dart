// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_stack_at_subscription_args_doc}
/// Arguments for getDeploymentStackAtSubscription.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_stack_at_subscription_args_doc}
class const GetDeploymentStackAtSubscriptionArgs({
  /// Name of the deployment stack.
  required final pulumi.Input<String> deploymentStackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentStackName': deploymentStackName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStackName: pulumi.decodeInput(
        map['deploymentStackName'],
        pulumi.decodeString,
      ),
    );
  }
}
