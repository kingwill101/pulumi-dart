// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_kube_scheduler_config_node_resources_fit_scoring_strategy.dart';

class const ClusterKubeSchedulerConfigNodeResourcesFit({
  /// Configuration block for the scoring strategy used to rank nodes during scheduling. Detailed below.
  final pulumi.Input<
    ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy?
  >?
  scoringStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scoringStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy,
            Map<String, dynamic>
          >(scoringStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scoringStrategy: pulumi.decodeOptionalObjectInput(
        map['scoringStrategy'],
        ClusterKubeSchedulerConfigNodeResourcesFitScoringStrategy.fromMap,
      ),
    );
  }
}
