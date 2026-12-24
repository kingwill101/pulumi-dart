// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoprovisioning_node_pool_defaults_container_v1beta1.dart';
import 'cluster_autoscaling_autoscaling_profile_container_v1beta1.dart';
import 'resource_limit_container_v1beta1.dart';

/// ClusterAutoscaling contains global, per-cluster information required by Cluster Autoscaler to automatically adjust the size of the cluster and create/delete node pools based on the current needs.
class const ClusterAutoscalingContainerV1beta1({
  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes can be created by NAP.
  final pulumi.Input<List<String>?>? autoprovisioningLocations,

  /// AutoprovisioningNodePoolDefaults contains defaults for a node pool created by NAP.
  final pulumi.Input<AutoprovisioningNodePoolDefaultsContainerV1beta1?>?
  autoprovisioningNodePoolDefaults,

  /// Defines autoscaling behaviour.
  final pulumi.Input<ClusterAutoscalingAutoscalingProfileContainerV1beta1?>?
  autoscalingProfile,

  /// Enables automatic node pool creation and deletion.
  final pulumi.Input<bool?>? enableNodeAutoprovisioning,

  /// Contains global constraints regarding minimum and maximum amount of resources in the cluster.
  final pulumi.Input<List<ResourceLimitContainerV1beta1>?>? resourceLimits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovisioningLocations': ?autoprovisioningLocations,
      'autoprovisioningNodePoolDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            AutoprovisioningNodePoolDefaultsContainerV1beta1,
            Map<String, dynamic>
          >(autoprovisioningNodePoolDefaults, (value) => value.toMap()),
      'autoscalingProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAutoscalingAutoscalingProfileContainerV1beta1,
            String
          >(autoscalingProfile, (value) => value.wireValue),
      'enableNodeAutoprovisioning': ?enableNodeAutoprovisioning,
      'resourceLimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceLimitContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            resourceLimits,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceLimitContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoprovisioningLocations: pulumi.decodeOptionalInput(
        map['autoprovisioningLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoprovisioningNodePoolDefaults: pulumi.decodeOptionalObjectInput(
        map['autoprovisioningNodePoolDefaults'],
        AutoprovisioningNodePoolDefaultsContainerV1beta1.fromMap,
      ),
      autoscalingProfile: pulumi.decodeEnumOptionalInput(
        map['autoscalingProfile'],
        ClusterAutoscalingAutoscalingProfileContainerV1beta1.fromValue,
      ),
      enableNodeAutoprovisioning: pulumi.decodeOptionalInput(
        map['enableNodeAutoprovisioning'],
        pulumi.decodeBool,
      ),
      resourceLimits: pulumi.decodeOptionalInput(
        map['resourceLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceLimitContainerV1beta1.fromMap,
        ),
      ),
    );
  }
}
