// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_service_agent_pool_properties.dart';

/// {@template pulumi_appplatform_build_service_agent_pool_args_doc}
/// The set of arguments for BuildServiceAgentPool.
/// {@endtemplate}
/// {@macro pulumi_appplatform_build_service_agent_pool_args_doc}
class const BuildServiceAgentPoolArgs({
  /// The name of the build service agent pool resource.
  final pulumi.Input<String?>? agentPoolName,

  /// The name of the build service resource.
  required final pulumi.Input<String> buildServiceName,

  /// build service agent pool properties
  final pulumi.Input<BuildServiceAgentPoolProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolName': ?agentPoolName,
      'buildServiceName': buildServiceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BuildServiceAgentPoolProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      buildServiceName: pulumi.decodeInput(
        map['buildServiceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BuildServiceAgentPoolProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
