// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_kube_scheduler_config_node_resources_fit_scoring_strategy_resource.dart';

class const ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy({
  /// List of resource weight configuration blocks for scoring nodes. Detailed below.
  final pulumi.Input<
    List<ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource>?
  >?
  resources,

  /// The scoring strategy type. Valid values are `LeastAllocated` and `MostAllocated`. Default is `LeastAllocated`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource
            >,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource
              .fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
