// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_config.dart';

/// Input properties used for looking up and filtering Addon resources.
class const AddonState({
  /// The ID of the addon.
  final pulumi.Input<String?>? addonId,

  /// The Vertex AI region where the BoostSpec Gemini model calls run for this API Hub instance.
  final pulumi.Input<String?>? boostSpecGeminiRegionId,

  /// The configuration of the addon.
  /// Structure is documented below.
  final pulumi.Input<AddonConfig?>? config,

  /// The time at which the addon was created.
  final pulumi.Input<String?>? createTime,

  /// The data source on which the addon operates.
  final pulumi.Input<String?>? dataSource,

  /// The description of the addon.
  final pulumi.Input<String?>? description,

  /// The display name of the addon.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The name of the addon. Format: `projects/{project}/locations/{location}/addons/{addon}`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The state of the addon.
  final pulumi.Input<String?>? state,

  /// The time at which the addon was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonId': ?addonId,
      'boostSpecGeminiRegionId': ?boostSpecGeminiRegionId,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            AddonConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createTime': ?createTime,
      'dataSource': ?dataSource,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonId: pulumi.decodeOptionalInput(map['addonId'], pulumi.decodeString),
      boostSpecGeminiRegionId: pulumi.decodeOptionalInput(
        map['boostSpecGeminiRegionId'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        AddonConfig.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
