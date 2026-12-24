// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_kube_scheduler_config_node_resources_fit_scoring_strategy.dart';

class const GetClusterKubeSchedulerConfigNodeResourcesFit({
  /// The scoring strategy used to rank nodes during scheduling.
  required final pulumi.Input<
    List<GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy>
  >
  scoringStrategies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scoringStrategies':
          pulumi.Input.mapInputValue<
            List<GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy>,
            List<Map<String, dynamic>>
          >(
            scoringStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scoringStrategies: pulumi.decodeInput(
        map['scoringStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy.fromMap,
        ),
      ),
    );
  }
}
