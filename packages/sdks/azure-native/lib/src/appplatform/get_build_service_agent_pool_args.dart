// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_get_build_service_agent_pool_args_doc}
/// Arguments for getBuildServiceAgentPool.
/// {@endtemplate}
/// {@macro pulumi_appplatform_get_build_service_agent_pool_args_doc}
class const GetBuildServiceAgentPoolArgs({
  /// The name of the build service agent pool resource.
  required final pulumi.Input<String> agentPoolName,

  /// The name of the build service resource.
  required final pulumi.Input<String> buildServiceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolName': agentPoolName,
      'buildServiceName': buildServiceName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolName: pulumi.decodeInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      buildServiceName: pulumi.decodeInput(
        map['buildServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
