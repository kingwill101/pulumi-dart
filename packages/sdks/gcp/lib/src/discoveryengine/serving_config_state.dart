// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServingConfig resources.
class const ServingConfigState({
  /// The resource IDs of the boost controls to be applied.
  final pulumi.Input<List<String>?>? boostControlIds,

  /// The collection ID. Currently only accepts "defaultCollection".
  final pulumi.Input<String?>? collectionId,

  /// The ID of the engine associated with the serving config.
  final pulumi.Input<String?>? engineId,

  /// The resource IDs of the filter controls to be applied.
  final pulumi.Input<List<String>?>? filterControlIds,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  final pulumi.Input<String?>? location,

  /// The unique full resource name of the serving config. Values are of the format
  /// `projects/{project}/locations/{location}/collections/{collection_id}/engines/{engine_id}/servingConfigs/{serving_config_id}`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The resource IDs of the promote controls to be applied.
  final pulumi.Input<List<String>?>? promoteControlIds,

  /// The resource IDs of the redirect controls to be applied.
  final pulumi.Input<List<String>?>? redirectControlIds,

  /// 'The unique ID of the serving config. Currently only accepts "defaultSearch".'
  final pulumi.Input<String?>? servingConfigId,

  /// The resource IDs of the synonyms controls to be applied.
  final pulumi.Input<List<String>?>? synonymsControlIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostControlIds': ?boostControlIds,
      'collectionId': ?collectionId,
      'engineId': ?engineId,
      'filterControlIds': ?filterControlIds,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'promoteControlIds': ?promoteControlIds,
      'redirectControlIds': ?redirectControlIds,
      'servingConfigId': ?servingConfigId,
      'synonymsControlIds': ?synonymsControlIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostControlIds: pulumi.decodeOptionalInput(
        map['boostControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      engineId: pulumi.decodeOptionalInput(
        map['engineId'],
        pulumi.decodeString,
      ),
      filterControlIds: pulumi.decodeOptionalInput(
        map['filterControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      promoteControlIds: pulumi.decodeOptionalInput(
        map['promoteControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redirectControlIds: pulumi.decodeOptionalInput(
        map['redirectControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      servingConfigId: pulumi.decodeOptionalInput(
        map['servingConfigId'],
        pulumi.decodeString,
      ),
      synonymsControlIds: pulumi.decodeOptionalInput(
        map['synonymsControlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
