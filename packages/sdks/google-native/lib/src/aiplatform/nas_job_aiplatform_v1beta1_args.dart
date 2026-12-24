// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec.dart';
import 'google_cloud_aiplatform_v1beta1_nas_job_spec.dart';

/// {@template pulumi_aiplatform_v1beta1_nas_job_aiplatform_v1beta1_args_doc}
/// The set of arguments for NasJob.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_nas_job_aiplatform_v1beta1_args_doc}
class const NasJobAiplatformV1beta1Args({
  /// The display name of the NasJob. The name can be up to 128 characters long and can consist of any UTF-8 characters.
  required final pulumi.Input<String> displayName,

  /// Optional. Enable a separation of Custom model training and restricted image training for tenant project.
  final pulumi.Input<bool?>? enableRestrictedImageTraining,

  /// Customer-managed encryption key options for a NasJob. If this is set, then all resources created by the NasJob will be encrypted with the provided encryption key.
  final pulumi.Input<GoogleCloudAiplatformV1beta1EncryptionSpec?>?
  encryptionSpec,

  /// The labels with user-defined metadata to organize NasJobs. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. See https://goo.gl/xmQnxf for more information and examples of labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The specification of a NasJob.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1NasJobSpec>
  nasJobSpec,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'enableRestrictedImageTraining': ?enableRestrictedImageTraining,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1EncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'nasJobSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1NasJobSpec,
            Map<String, dynamic>
          >(nasJobSpec, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableRestrictedImageTraining: pulumi.decodeOptionalInput(
        map['enableRestrictedImageTraining'],
        pulumi.decodeBool,
      ),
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
      nasJobSpec: pulumi.decodeObjectInput(
        map['nasJobSpec'],
        GoogleCloudAiplatformV1beta1NasJobSpec.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
