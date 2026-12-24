// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoprovisioning_node_pool_defaults_response_container_v1beta1.dart';
import 'resource_limit_response_container_v1beta1.dart';

/// ClusterAutoscaling contains global, per-cluster information required by Cluster Autoscaler to automatically adjust the size of the cluster and create/delete node pools based on the current needs.
class const ClusterAutoscalingResponseContainerV1beta1({
  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes can be created by NAP.
  required final pulumi.Input<List<String>> autoprovisioningLocations,

  /// AutoprovisioningNodePoolDefaults contains defaults for a node pool created by NAP.
  required final pulumi.Input<
    AutoprovisioningNodePoolDefaultsResponseContainerV1beta1
  >
  autoprovisioningNodePoolDefaults,

  /// Defines autoscaling behaviour.
  required final pulumi.Input<String> autoscalingProfile,

  /// Enables automatic node pool creation and deletion.
  required final pulumi.Input<bool> enableNodeAutoprovisioning,

  /// Contains global constraints regarding minimum and maximum amount of resources in the cluster.
  required final pulumi.Input<List<ResourceLimitResponseContainerV1beta1>>
  resourceLimits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovisioningLocations': autoprovisioningLocations,
      'autoprovisioningNodePoolDefaults':
          pulumi.Input.mapInputValue<
            AutoprovisioningNodePoolDefaultsResponseContainerV1beta1,
            Map<String, dynamic>
          >(autoprovisioningNodePoolDefaults, (value) => value.toMap()),
      'autoscalingProfile': autoscalingProfile,
      'enableNodeAutoprovisioning': enableNodeAutoprovisioning,
      'resourceLimits':
          pulumi.Input.mapInputValue<
            List<ResourceLimitResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            resourceLimits,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceLimitResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoprovisioningLocations: pulumi.decodeInput(
        map['autoprovisioningLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoprovisioningNodePoolDefaults: pulumi.decodeObjectInput(
        map['autoprovisioningNodePoolDefaults'],
        AutoprovisioningNodePoolDefaultsResponseContainerV1beta1.fromMap,
      ),
      autoscalingProfile: pulumi.decodeInput(
        map['autoscalingProfile'],
        pulumi.decodeString,
      ),
      enableNodeAutoprovisioning: pulumi.decodeInput(
        map['enableNodeAutoprovisioning'],
        pulumi.decodeBool,
      ),
      resourceLimits: pulumi.decodeInput(
        map['resourceLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceLimitResponseContainerV1beta1.fromMap,
        ),
      ),
    );
  }
}
