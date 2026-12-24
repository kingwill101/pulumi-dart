// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_custom_job_spec.dart';
import 'google_cloud_aiplatform_v1beta1_encryption_spec.dart';
import 'google_cloud_aiplatform_v1beta1_study_spec.dart';

/// {@template pulumi_aiplatform_v1beta1_hyperparameter_tuning_job_aiplatform_v1beta1_args_doc}
/// The set of arguments for HyperparameterTuningJob.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_hyperparameter_tuning_job_aiplatform_v1beta1_args_doc}
class const HyperparameterTuningJobAiplatformV1beta1Args({
  /// The display name of the HyperparameterTuningJob. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Customer-managed encryption key options for a HyperparameterTuningJob. If this is set, then all resources created by the HyperparameterTuningJob will be encrypted with the provided encryption key.
  final pulumi.Input<GoogleCloudAiplatformV1beta1EncryptionSpec?>?
  encryptionSpec,

  /// The labels with user-defined metadata to organize HyperparameterTuningJobs. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The number of failed Trials that need to be seen before failing the HyperparameterTuningJob. If set to 0, Vertex AI decides how many Trials must fail before the whole job fails.
  final pulumi.Input<int?>? maxFailedTrialCount,

  /// The desired total number of Trials.
  required final pulumi.Input<int> maxTrialCount,

  /// The desired number of Trials to run in parallel.
  required final pulumi.Input<int> parallelTrialCount,
  final pulumi.Input<String?>? project,

  /// Study configuration of the HyperparameterTuningJob.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1StudySpec> studySpec,

  /// The spec of a trial job. The same spec applies to the CustomJobs created in all the trials.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1CustomJobSpec>
  trialJobSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1EncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'maxFailedTrialCount': ?maxFailedTrialCount,
      'maxTrialCount': maxTrialCount,
      'parallelTrialCount': parallelTrialCount,
      'project': ?project,
      'studySpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1StudySpec,
            Map<String, dynamic>
          >(studySpec, (value) => value.toMap()),
      'trialJobSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1CustomJobSpec,
            Map<String, dynamic>
          >(trialJobSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxFailedTrialCount: pulumi.decodeOptionalInput(
        map['maxFailedTrialCount'],
        pulumi.decodeInt,
      ),
      maxTrialCount: pulumi.decodeInput(map['maxTrialCount'], pulumi.decodeInt),
      parallelTrialCount: pulumi.decodeInput(
        map['parallelTrialCount'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      studySpec: pulumi.decodeObjectInput(
        map['studySpec'],
        GoogleCloudAiplatformV1beta1StudySpec.fromMap,
      ),
      trialJobSpec: pulumi.decodeObjectInput(
        map['trialJobSpec'],
        GoogleCloudAiplatformV1beta1CustomJobSpec.fromMap,
      ),
    );
  }
}
