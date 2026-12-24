// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_config_source_patch.dart';
import 'node_pod_preemption_policy_patch.dart';
import 'taint_patch.dart';

/// NodeSpec describes the attributes that a node is created with.
class const NodeSpecPatch({
  /// Deprecated: Previously used to specify the source of the node's configuration for the DynamicKubeletConfig feature. This feature is removed.
  final pulumi.Input<NodeConfigSourcePatch?>? configSource,

  /// Deprecated. Not all kubelets will set this field. Remove field after 1.13. see: https://issues.k8s.io/61966
  final pulumi.Input<String?>? externalID,

  /// PodCIDR represents the pod IP range assigned to the node.
  final pulumi.Input<String?>? podCIDR,

  /// podCIDRs represents the IP ranges assigned to the node for usage by Pods on that node. If this field is specified, the 0th entry must match the podCIDR field. It may contain at most 1 value for each of IPv4 and IPv6.
  final pulumi.Input<List<String>?>? podCIDRs,

  /// PodPreemptionPolicy controls the node-level preemption behaviors for pods on this node. This is an alpha field and requires enabling the InPlacePodVerticalScalingSchedulerPreemption feature gate.
  final pulumi.Input<NodePodPreemptionPolicyPatch?>? podPreemptionPolicy,

  /// ID of the node assigned by the cloud provider in the format: &lt;ProviderName&gt;://&lt;ProviderSpecificNodeID&gt;
  final pulumi.Input<String?>? providerID,

  /// If specified, the node's taints.
  final pulumi.Input<List<TaintPatch>?>? taints,

  /// Unschedulable controls node schedulability of new pods. By default, node is schedulable. More info: https://kubernetes.io/docs/concepts/nodes/node/#manual-node-administration
  final pulumi.Input<bool?>? unschedulable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSource':
          ?pulumi.Input.mapOptionalInputValue<
            NodeConfigSourcePatch,
            Map<String, dynamic>
          >(configSource, (value) => value.toMap()),
      'externalID': ?externalID,
      'podCIDR': ?podCIDR,
      'podCIDRs': ?podCIDRs,
      'podPreemptionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NodePodPreemptionPolicyPatch,
            Map<String, dynamic>
          >(podPreemptionPolicy, (value) => value.toMap()),
      'providerID': ?providerID,
      'taints':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaintPatch>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<TaintPatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'unschedulable': ?unschedulable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configSource: pulumi.decodeOptionalObjectInput(
        map['configSource'],
        NodeConfigSourcePatch.fromMap,
      ),
      externalID: pulumi.decodeOptionalInput(
        map['externalID'],
        pulumi.decodeString,
      ),
      podCIDR: pulumi.decodeOptionalInput(map['podCIDR'], pulumi.decodeString),
      podCIDRs: pulumi.decodeOptionalInput(
        map['podCIDRs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      podPreemptionPolicy: pulumi.decodeOptionalObjectInput(
        map['podPreemptionPolicy'],
        NodePodPreemptionPolicyPatch.fromMap,
      ),
      providerID: pulumi.decodeOptionalInput(
        map['providerID'],
        pulumi.decodeString,
      ),
      taints: pulumi.decodeOptionalInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, TaintPatch.fromMap),
      ),
      unschedulable: pulumi.decodeOptionalInput(
        map['unschedulable'],
        pulumi.decodeBool,
      ),
    );
  }
}
