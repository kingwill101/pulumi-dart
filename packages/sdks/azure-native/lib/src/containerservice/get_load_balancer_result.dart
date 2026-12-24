// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label_selector_load_balancer_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  /// Whether to automatically place services on the load balancer. If not supplied, the default value is true. If set to false manually, both of the external and the internal load balancer will not be selected for services unless they explicitly target it.
  final bool? allowServicePlacement,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Nodes that match this selector will be possible members of this load balancer.
  final LabelSelectorLoadBalancerResponse? nodeSelector,

  /// Required field. A string value that must specify the ID of an existing agent pool. All nodes in the given pool will always be added to this load balancer. This agent pool must have at least one node and minCount&gt;=1 for autoscaling operations. An agent pool can only be the primary pool for a single load balancer.
  final String? primaryAgentPoolName,

  /// The current provisioning state.
  final String? provisioningState,

  /// Only services that must match this selector can be placed on this load balancer.
  final LabelSelectorLoadBalancerResponse? serviceLabelSelector,

  /// Services created in namespaces that match the selector can be placed on this load balancer.
  final LabelSelectorLoadBalancerResponse? serviceNamespaceSelector,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowServicePlacement': ?allowServicePlacement,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'nodeSelector': ?nodeSelector?.toMap(),
      'primaryAgentPoolName': ?primaryAgentPoolName,
      'provisioningState': ?provisioningState,
      'serviceLabelSelector': ?serviceLabelSelector?.toMap(),
      'serviceNamespaceSelector': ?serviceNamespaceSelector?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowServicePlacement: pulumi.decodeOptional(
        map['allowServicePlacement'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeSelector: pulumi.decodeNullableObject(
        map['nodeSelector'],
        LabelSelectorLoadBalancerResponse.fromMap,
      ),
      primaryAgentPoolName: pulumi.decodeOptional(
        map['primaryAgentPoolName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceLabelSelector: pulumi.decodeNullableObject(
        map['serviceLabelSelector'],
        LabelSelectorLoadBalancerResponse.fromMap,
      ),
      serviceNamespaceSelector: pulumi.decodeNullableObject(
        map['serviceNamespaceSelector'],
        LabelSelectorLoadBalancerResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
