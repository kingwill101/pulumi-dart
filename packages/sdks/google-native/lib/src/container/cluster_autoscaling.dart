// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoprovisioning_node_pool_defaults.dart';
import 'cluster_autoscaling_autoscaling_profile.dart';
import 'resource_limit.dart';

/// ClusterAutoscaling contains global, per-cluster information required by Cluster Autoscaler to automatically adjust the size of the cluster and create/delete node pools based on the current needs.
class const ClusterAutoscaling({
  /// The list of Google Compute Engine [zones](https://cloud.google.com/compute/docs/zones#available) in which the NodePool's nodes can be created by NAP.
  final pulumi.Input<List<String>?>? autoprovisioningLocations,

  /// AutoprovisioningNodePoolDefaults contains defaults for a node pool created by NAP.
  final pulumi.Input<AutoprovisioningNodePoolDefaults?>?
  autoprovisioningNodePoolDefaults,

  /// Defines autoscaling behaviour.
  final pulumi.Input<ClusterAutoscalingAutoscalingProfile?>? autoscalingProfile,

  /// Enables automatic node pool creation and deletion.
  final pulumi.Input<bool?>? enableNodeAutoprovisioning,

  /// Contains global constraints regarding minimum and maximum amount of resources in the cluster.
  final pulumi.Input<List<ResourceLimit>?>? resourceLimits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoprovisioningLocations': ?autoprovisioningLocations,
      'autoprovisioningNodePoolDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            AutoprovisioningNodePoolDefaults,
            Map<String, dynamic>
          >(autoprovisioningNodePoolDefaults, (value) => value.toMap()),
      'autoscalingProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAutoscalingAutoscalingProfile,
            String
          >(autoscalingProfile, (value) => value.wireValue),
      'enableNodeAutoprovisioning': ?enableNodeAutoprovisioning,
      'resourceLimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceLimit>,
            List<Map<String, dynamic>>
          >(
            resourceLimits,
            (value) =>
                pulumi.Input.encodeList<ResourceLimit, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        AutoprovisioningNodePoolDefaults.fromMap,
      ),
      autoscalingProfile: pulumi.decodeEnumOptionalInput(
        map['autoscalingProfile'],
        ClusterAutoscalingAutoscalingProfile.fromValue,
      ),
      enableNodeAutoprovisioning: pulumi.decodeOptionalInput(
        map['enableNodeAutoprovisioning'],
        pulumi.decodeBool,
      ),
      resourceLimits: pulumi.decodeOptionalInput(
        map['resourceLimits'],
        (value) => pulumi.decodeObjectList(value, ResourceLimit.fromMap),
      ),
    );
  }
}
