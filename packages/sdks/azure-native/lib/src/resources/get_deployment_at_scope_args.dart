// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_at_scope_args_doc}
/// Arguments for getDeploymentAtScope.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_at_scope_args_doc}
class const GetDeploymentAtScopeArgs({
  /// The name of the deployment.
  required final pulumi.Input<String> deploymentName,

  /// The resource scope.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentName': deploymentName, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
