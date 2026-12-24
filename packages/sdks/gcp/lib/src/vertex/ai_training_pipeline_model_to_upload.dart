// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_training_pipeline_model_to_upload_container_spec.dart';
import 'ai_training_pipeline_model_to_upload_encryption_spec.dart';
import 'ai_training_pipeline_model_to_upload_explanation_spec.dart';

class const AiTrainingPipelineModelToUpload({
  /// The path to the directory containing the Model artifact and any of its supporting files.
  final pulumi.Input<String?>? artifactUri,

  /// The specification of the container that is to be used when deploying this Model.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineModelToUploadContainerSpec?>?
  containerSpec,

  /// The description of the Model.
  final pulumi.Input<String?>? description,

  /// The user-defined name of the Model.
  required final pulumi.Input<String> displayName,

  /// Customer-managed encryption key spec for a Model.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineModelToUploadEncryptionSpec?>?
  encryptionSpec,

  /// Specification of Model explanation.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineModelToUploadExplanationSpec?>?
  explanationSpec,

  /// The labels with user-defined metadata to organize your Models.
  final pulumi.Input<Map<String, String>?>? labels,

  /// (Output)
  /// The resource name of the Model.
  final pulumi.Input<String?>? name,

  /// User provided version aliases so that a model version can be referenced using alias.
  final pulumi.Input<List<String>?>? versionAliases,

  /// The description of this version.
  final pulumi.Input<String?>? versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactUri': ?artifactUri,
      'containerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineModelToUploadContainerSpec,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineModelToUploadEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'explanationSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineModelToUploadExplanationSpec,
            Map<String, dynamic>
          >(explanationSpec, (value) => value.toMap()),
      'labels': ?labels,
      'name': ?name,
      'versionAliases': ?versionAliases,
      'versionDescription': ?versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactUri: pulumi.decodeOptionalInput(
        map['artifactUri'],
        pulumi.decodeString,
      ),
      containerSpec: pulumi.decodeOptionalObjectInput(
        map['containerSpec'],
        AiTrainingPipelineModelToUploadContainerSpec.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiTrainingPipelineModelToUploadEncryptionSpec.fromMap,
      ),
      explanationSpec: pulumi.decodeOptionalObjectInput(
        map['explanationSpec'],
        AiTrainingPipelineModelToUploadExplanationSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      versionAliases: pulumi.decodeOptionalInput(
        map['versionAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
