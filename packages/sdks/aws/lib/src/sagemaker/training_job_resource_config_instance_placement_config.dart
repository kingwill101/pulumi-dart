// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_resource_config_instance_placement_config_placement_specification.dart';

class const TrainingJobResourceConfigInstancePlacementConfig({
  /// Whether to enable multiple jobs on the same instance.
  final pulumi.Input<bool?>? enableMultipleJobs,

  /// Placement specifications for instance placement. See `placementSpecifications` below.
  final pulumi.Input<
    List<
      TrainingJobResourceConfigInstancePlacementConfigPlacementSpecification
    >?
  >?
  placementSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMultipleJobs': ?enableMultipleJobs,
      'placementSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TrainingJobResourceConfigInstancePlacementConfigPlacementSpecification
            >,
            List<Map<String, dynamic>>
          >(
            placementSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  TrainingJobResourceConfigInstancePlacementConfigPlacementSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMultipleJobs: pulumi.decodeOptionalInput(
        map['enableMultipleJobs'],
        pulumi.decodeBool,
      ),
      placementSpecifications: pulumi.decodeOptionalInput(
        map['placementSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          TrainingJobResourceConfigInstancePlacementConfigPlacementSpecification
              .fromMap,
        ),
      ),
    );
  }
}
