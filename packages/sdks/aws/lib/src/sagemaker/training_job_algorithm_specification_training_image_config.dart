// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_algorithm_specification_training_image_config_training_repository_auth_config.dart';

class const TrainingJobAlgorithmSpecificationTrainingImageConfig({
  /// Access mode for the training image repository.
  final pulumi.Input<String?>? trainingRepositoryAccessMode,

  /// Authentication configuration for the training image repository. See `trainingRepositoryAuthConfig` below.
  final pulumi.Input<
    TrainingJobAlgorithmSpecificationTrainingImageConfigTrainingRepositoryAuthConfig?
  >?
  trainingRepositoryAuthConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trainingRepositoryAccessMode': ?trainingRepositoryAccessMode,
      'trainingRepositoryAuthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobAlgorithmSpecificationTrainingImageConfigTrainingRepositoryAuthConfig,
            Map<String, dynamic>
          >(trainingRepositoryAuthConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingRepositoryAccessMode: pulumi.decodeOptionalInput(
        map['trainingRepositoryAccessMode'],
        pulumi.decodeString,
      ),
      trainingRepositoryAuthConfig: pulumi.decodeOptionalObjectInput(
        map['trainingRepositoryAuthConfig'],
        TrainingJobAlgorithmSpecificationTrainingImageConfigTrainingRepositoryAuthConfig
            .fromMap,
      ),
    );
  }
}
