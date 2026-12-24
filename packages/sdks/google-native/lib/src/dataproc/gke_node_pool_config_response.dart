// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_node_config_response.dart';
import 'gke_node_pool_autoscaling_config_response.dart';

/// The configuration of a GKE node pool used by a Dataproc-on-GKE cluster (https://cloud.google.com/dataproc/docs/concepts/jobs/dataproc-gke#create-a-dataproc-on-gke-cluster).
class const GkeNodePoolConfigResponse({
  /// Optional. The autoscaler configuration for this node pool. The autoscaler is enabled only when a valid configuration is present.
  required final pulumi.Input<GkeNodePoolAutoscalingConfigResponse> autoscaling,

  /// Optional. The node pool configuration.
  required final pulumi.Input<GkeNodeConfigResponse> config,

  /// Optional. The list of Compute Engine zones (https://cloud.google.com/compute/docs/zones#available) where node pool nodes associated with a Dataproc on GKE virtual cluster will be located.Note: All node pools associated with a virtual cluster must be located in the same region as the virtual cluster, and they must be located in the same zone within that region.If a location is not specified during node pool creation, Dataproc on GKE will choose the zone.
  required final pulumi.Input<List<String>> locations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          pulumi.Input.mapInputValue<
            GkeNodePoolAutoscalingConfigResponse,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'config':
          pulumi.Input.mapInputValue<
            GkeNodeConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'locations': locations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeObjectInput(
        map['autoscaling'],
        GkeNodePoolAutoscalingConfigResponse.fromMap,
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        GkeNodeConfigResponse.fromMap,
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
