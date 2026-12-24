// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_at_subscription_scope_args_doc}
/// Arguments for getDeploymentAtSubscriptionScope.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_at_subscription_scope_args_doc}
class const GetDeploymentAtSubscriptionScopeArgs({
  /// The name of the deployment.
  required final pulumi.Input<String> deploymentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentName': deploymentName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
    );
  }
}
