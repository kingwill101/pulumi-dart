// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_reference.dart';
import 'flavor_data.dart';

/// Model asset version details.
class ModelVersionProperties {
  /// Array of dataset references
  final pulumi.Input<List<DatasetReference>?>? datasets;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Mapping of model flavors to their properties.
  final pulumi.Input<Map<String, FlavorData>?>? flavors;

  /// If the name version are system generated (anonymous registration).
  final pulumi.Input<bool?>? isAnonymous;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Name of the training job which produced this model
  final pulumi.Input<String?>? jobName;

  /// The storage format for this entity. Used for NCD.
  final pulumi.Input<String?>? modelType;

  /// The URI path to the model contents.
  final pulumi.Input<String?>? modelUri;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Stage in the model lifecycle assigned to this model
  final pulumi.Input<String?>? stage;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [ModelVersionProperties].
  /// [datasets] Array of dataset references
  /// [description] The asset description text.
  /// [flavors] Mapping of model flavors to their properties.
  /// [isAnonymous] If the name version are system generated (anonymous registration).
  /// [isArchived] Is the asset archived?
  /// [jobName] Name of the training job which produced this model
  /// [modelType] The storage format for this entity. Used for NCD.
  /// [modelUri] The URI path to the model contents.
  /// [properties] The asset property dictionary.
  /// [stage] Stage in the model lifecycle assigned to this model
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.datasets,
    this.description,
    this.flavors,
    pulumi.Input<bool?>? isAnonymous,
    pulumi.Input<bool?>? isArchived,
    this.jobName,
    this.modelType,
    this.modelUri,
    this.properties,
    this.stage,
    this.tags,
  }) : isAnonymous = isAnonymous ?? pulumi.Input.fromValue(false),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReference>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<DatasetReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': ?description,
      'flavors':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, FlavorData>,
            Map<String, Map<String, dynamic>>
          >(
            flavors,
            (value) =>
                pulumi.Input.encodeMapValues<FlavorData, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'isAnonymous': ?isAnonymous,
      'isArchived': ?isArchived,
      'jobName': ?jobName,
      'modelType': ?modelType,
      'modelUri': ?modelUri,
      'properties': ?properties,
      'stage': ?stage,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, DatasetReference.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      flavors: pulumi.decodeOptionalInput(
        map['flavors'],
        (value) => pulumi.decodeObjectMap(value, FlavorData.fromMap),
      ),
      isAnonymous: pulumi.decodeOptionalInput(
        map['isAnonymous'],
        pulumi.decodeBool,
      ),
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      modelType: pulumi.decodeOptionalInput(
        map['modelType'],
        pulumi.decodeString,
      ),
      modelUri: pulumi.decodeOptionalInput(
        map['modelUri'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
