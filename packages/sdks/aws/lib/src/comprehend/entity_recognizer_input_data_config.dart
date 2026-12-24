// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_recognizer_input_data_config_annotations.dart';
import 'entity_recognizer_input_data_config_augmented_manifest.dart';
import 'entity_recognizer_input_data_config_documents.dart';
import 'entity_recognizer_input_data_config_entity_list.dart';
import 'entity_recognizer_input_data_config_entity_type.dart';

class const EntityRecognizerInputDataConfig({
  /// Specifies location of the document annotation data.
  /// See the `annotations` Configuration Block section below.
  /// One of `annotations` or `entityList` is required.
  final pulumi.Input<EntityRecognizerInputDataConfigAnnotations?>? annotations,

  /// List of training datasets produced by Amazon SageMaker AI Ground Truth.
  /// Used if `dataFormat` is `AUGMENTED_MANIFEST`.
  /// See the `augmentedManifests` Configuration Block section below.
  final pulumi.Input<List<EntityRecognizerInputDataConfigAugmentedManifest>?>?
  augmentedManifests,

  /// The format for the training data.
  /// One of `COMPREHEND_CSV` or `AUGMENTED_MANIFEST`.
  final pulumi.Input<String?>? dataFormat,

  /// Specifies a collection of training documents.
  /// Used if `dataFormat` is `COMPREHEND_CSV`.
  /// See the `documents` Configuration Block section below.
  final pulumi.Input<EntityRecognizerInputDataConfigDocuments?>? documents,

  /// Specifies location of the entity list data.
  /// See the `entityList` Configuration Block section below.
  /// One of `entityList` or `annotations` is required.
  final pulumi.Input<EntityRecognizerInputDataConfigEntityList?>? entityList,

  /// Set of entity types to be recognized.
  /// Has a maximum of 25 items.
  /// See the `entityTypes` Configuration Block section below.
  required final pulumi.Input<List<EntityRecognizerInputDataConfigEntityType>>
  entityTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations':
          ?pulumi.Input.mapOptionalInputValue<
            EntityRecognizerInputDataConfigAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'augmentedManifests':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntityRecognizerInputDataConfigAugmentedManifest>,
            List<Map<String, dynamic>>
          >(
            augmentedManifests,
            (value) =>
                pulumi.Input.encodeList<
                  EntityRecognizerInputDataConfigAugmentedManifest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataFormat': ?dataFormat,
      'documents':
          ?pulumi.Input.mapOptionalInputValue<
            EntityRecognizerInputDataConfigDocuments,
            Map<String, dynamic>
          >(documents, (value) => value.toMap()),
      'entityList':
          ?pulumi.Input.mapOptionalInputValue<
            EntityRecognizerInputDataConfigEntityList,
            Map<String, dynamic>
          >(entityList, (value) => value.toMap()),
      'entityTypes':
          pulumi.Input.mapInputValue<
            List<EntityRecognizerInputDataConfigEntityType>,
            List<Map<String, dynamic>>
          >(
            entityTypes,
            (value) =>
                pulumi.Input.encodeList<
                  EntityRecognizerInputDataConfigEntityType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalObjectInput(
        map['annotations'],
        EntityRecognizerInputDataConfigAnnotations.fromMap,
      ),
      augmentedManifests: pulumi.decodeOptionalInput(
        map['augmentedManifests'],
        (value) => pulumi.decodeObjectList(
          value,
          EntityRecognizerInputDataConfigAugmentedManifest.fromMap,
        ),
      ),
      dataFormat: pulumi.decodeOptionalInput(
        map['dataFormat'],
        pulumi.decodeString,
      ),
      documents: pulumi.decodeOptionalObjectInput(
        map['documents'],
        EntityRecognizerInputDataConfigDocuments.fromMap,
      ),
      entityList: pulumi.decodeOptionalObjectInput(
        map['entityList'],
        EntityRecognizerInputDataConfigEntityList.fromMap,
      ),
      entityTypes: pulumi.decodeInput(
        map['entityTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          EntityRecognizerInputDataConfigEntityType.fromMap,
        ),
      ),
    );
  }
}
