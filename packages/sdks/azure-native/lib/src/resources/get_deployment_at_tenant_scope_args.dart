// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_at_tenant_scope_args_doc}
/// Arguments for getDeploymentAtTenantScope.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_at_tenant_scope_args_doc}
class const GetDeploymentAtTenantScopeArgs({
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
