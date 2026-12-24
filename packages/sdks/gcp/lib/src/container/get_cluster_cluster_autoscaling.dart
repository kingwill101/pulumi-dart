// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_cluster_autoscaling_auto_provisioning_default.dart';
import 'get_cluster_cluster_autoscaling_resource_limit.dart';

class const GetClusterClusterAutoscaling({
  /// Contains defaults for a node pool created by NAP.
  required final pulumi.Input<
    List<GetClusterClusterAutoscalingAutoProvisioningDefault>
  >
  autoProvisioningDefaults,

  /// The list of Google Compute Engine zones in which the NodePool's nodes can be created by NAP.
  required final pulumi.Input<List<String>> autoProvisioningLocations,

  /// Configuration options for the Autoscaling profile feature, which lets you choose whether the cluster autoscaler should optimize for resource utilization or resource availability when deciding to remove nodes from a cluster. Can be BALANCED or OPTIMIZE_UTILIZATION. Defaults to BALANCED.
  required final pulumi.Input<String> autoscalingProfile,

  /// Specifies whether default compute class behaviour is enabled. If enabled, cluster autoscaler will use Compute Class with name default for all the workloads, if not overriden.
  required final pulumi.Input<bool> defaultComputeClassEnabled,

  /// Whether node auto-provisioning is enabled. Resource limits for cpu and memory must be defined to enable node auto-provisioning.
  required final pulumi.Input<bool> enabled,

  /// Global constraints for machine resources in the cluster. Configuring the cpu and memory types is required if node auto-provisioning is enabled. These limits will apply to node pool autoscaling in addition to node auto-provisioning.
  required final pulumi.Input<List<GetClusterClusterAutoscalingResourceLimit>>
  resourceLimits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProvisioningDefaults':
          pulumi.Input.mapInputValue<
            List<GetClusterClusterAutoscalingAutoProvisioningDefault>,
            List<Map<String, dynamic>>
          >(
            autoProvisioningDefaults,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingAutoProvisioningDefault,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoProvisioningLocations': autoProvisioningLocations,
      'autoscalingProfile': autoscalingProfile,
      'defaultComputeClassEnabled': defaultComputeClassEnabled,
      'enabled': enabled,
      'resourceLimits':
          pulumi.Input.mapInputValue<
            List<GetClusterClusterAutoscalingResourceLimit>,
            List<Map<String, dynamic>>
          >(
            resourceLimits,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterClusterAutoscalingResourceLimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvisioningDefaults: pulumi.decodeInput(
        map['autoProvisioningDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingAutoProvisioningDefault.fromMap,
        ),
      ),
      autoProvisioningLocations: pulumi.decodeInput(
        map['autoProvisioningLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoscalingProfile: pulumi.decodeInput(
        map['autoscalingProfile'],
        pulumi.decodeString,
      ),
      defaultComputeClassEnabled: pulumi.decodeInput(
        map['defaultComputeClassEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      resourceLimits: pulumi.decodeInput(
        map['resourceLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterClusterAutoscalingResourceLimit.fromMap,
        ),
      ),
    );
  }
}
