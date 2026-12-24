// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_kube_scheduler_config_node_resources_fit_scoring_strategy_resource.dart';

class const GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy({
  /// List of resource weights for scoring nodes.
  required final pulumi.Input<
    List<GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource>
  >
  resources,

  /// The scoring strategy type (`LeastAllocated` or `MostAllocated`).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resources':
          pulumi.Input.mapInputValue<
            List<
              GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource
            >,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategyResource
              .fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
