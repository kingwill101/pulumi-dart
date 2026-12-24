// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label_selector.dart';

/// {@template pulumi_containerservice_load_balancer_args_doc}
/// The set of arguments for LoadBalancer.
/// {@endtemplate}
/// {@macro pulumi_containerservice_load_balancer_args_doc}
class const LoadBalancerArgs({
  /// Whether to automatically place services on the load balancer. If not supplied, the default value is true. If set to false manually, both of the external and the internal load balancer will not be selected for services unless they explicitly target it.
  final pulumi.Input<bool?>? allowServicePlacement,

  /// The name of the load balancer.
  final pulumi.Input<String?>? loadBalancerName,

  /// Name of the public load balancer. There will be an internal load balancer created if needed, and the name will be `&lt;name&gt;-internal`. The internal lb shares the same configurations as the external one. The internal lbs are not needed to be included in LoadBalancer list. There must be a name of kubernetes in the list.
  required final pulumi.Input<String> name,

  /// Nodes that match this selector will be possible members of this load balancer.
  final pulumi.Input<LabelSelector?>? nodeSelector,

  /// Required field. A string value that must specify the ID of an existing agent pool. All nodes in the given pool will always be added to this load balancer. This agent pool must have at least one node and minCount&gt;=1 for autoscaling operations. An agent pool can only be the primary pool for a single load balancer.
  required final pulumi.Input<String> primaryAgentPoolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// Only services that must match this selector can be placed on this load balancer.
  final pulumi.Input<LabelSelector?>? serviceLabelSelector,

  /// Services created in namespaces that match the selector can be placed on this load balancer.
  final pulumi.Input<LabelSelector?>? serviceNamespaceSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowServicePlacement': ?allowServicePlacement,
      'loadBalancerName': ?loadBalancerName,
      'name': name,
      'nodeSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(nodeSelector, (value) => value.toMap()),
      'primaryAgentPoolName': primaryAgentPoolName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'serviceLabelSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(serviceLabelSelector, (value) => value.toMap()),
      'serviceNamespaceSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(serviceNamespaceSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowServicePlacement: pulumi.decodeOptionalInput(
        map['allowServicePlacement'],
        pulumi.decodeBool,
      ),
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeSelector: pulumi.decodeOptionalObjectInput(
        map['nodeSelector'],
        LabelSelector.fromMap,
      ),
      primaryAgentPoolName: pulumi.decodeInput(
        map['primaryAgentPoolName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      serviceLabelSelector: pulumi.decodeOptionalObjectInput(
        map['serviceLabelSelector'],
        LabelSelector.fromMap,
      ),
      serviceNamespaceSelector: pulumi.decodeOptionalObjectInput(
        map['serviceNamespaceSelector'],
        LabelSelector.fromMap,
      ),
    );
  }
}
