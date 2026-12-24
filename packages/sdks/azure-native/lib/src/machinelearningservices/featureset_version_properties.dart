// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'featureset_specification.dart';
import 'materialization_settings.dart';

/// DTO object representing feature set version
class FeaturesetVersionProperties {
  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Specifies list of entities
  final pulumi.Input<List<String>?>? entities;

  /// If the name version are system generated (anonymous registration).
  final pulumi.Input<bool?>? isAnonymous;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Specifies the materialization settings
  final pulumi.Input<MaterializationSettings?>? materializationSettings;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Specifies the feature spec details
  final pulumi.Input<FeaturesetSpecification?>? specification;

  /// Specifies the asset stage
  final pulumi.Input<String?>? stage;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [FeaturesetVersionProperties].
  /// [description] The asset description text.
  /// [entities] Specifies list of entities
  /// [isAnonymous] If the name version are system generated (anonymous registration).
  /// [isArchived] Is the asset archived?
  /// [materializationSettings] Specifies the materialization settings
  /// [properties] The asset property dictionary.
  /// [specification] Specifies the feature spec details
  /// [stage] Specifies the asset stage
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.description,
    this.entities,
    pulumi.Input<bool?>? isAnonymous,
    pulumi.Input<bool?>? isArchived,
    this.materializationSettings,
    this.properties,
    this.specification,
    this.stage,
    this.tags,
  }) : isAnonymous = isAnonymous ?? pulumi.Input.fromValue(false),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'entities': ?entities,
      'isAnonymous': ?isAnonymous,
      'isArchived': ?isArchived,
      'materializationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MaterializationSettings,
            Map<String, dynamic>
          >(materializationSettings, (value) => value.toMap()),
      'properties': ?properties,
      'specification':
          ?pulumi.Input.mapOptionalInputValue<
            FeaturesetSpecification,
            Map<String, dynamic>
          >(specification, (value) => value.toMap()),
      'stage': ?stage,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      entities: pulumi.decodeOptionalInput(
        map['entities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isAnonymous: pulumi.decodeOptionalInput(
        map['isAnonymous'],
        pulumi.decodeBool,
      ),
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
      ),
      materializationSettings: pulumi.decodeOptionalObjectInput(
        map['materializationSettings'],
        MaterializationSettings.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      specification: pulumi.decodeOptionalObjectInput(
        map['specification'],
        FeaturesetSpecification.fromMap,
      ),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
