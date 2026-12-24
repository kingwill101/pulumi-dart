// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_toolset_open_api_toolset.dart';

class const AppVersionSnapshotToolset({
  /// (Output)
  /// Timestamp when the toolset was created.
  final pulumi.Input<String?>? createTime,

  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// The display name of the app version.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// ETag used to ensure the object hasn't changed during a read-modify-write
  /// operation. If the etag is empty, the update will overwrite any concurrent
  /// changes.
  final pulumi.Input<String?>? etag,

  /// (Output)
  /// Possible values:
  /// SYNCHRONOUS
  /// ASYNCHRONOUS
  final pulumi.Input<String?>? executionType,

  /// (Output)
  /// Identifier. The unique identifier of the toolset.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/toolsets/{toolset}`
  final pulumi.Input<String?>? name,

  /// (Output)
  /// A toolset that contains a list of tools that are defined by an OpenAPI
  /// schema.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolsetOpenApiToolset>?>?
  openApiToolsets,

  /// (Output)
  /// Timestamp when the toolset was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'executionType': ?executionType,
      'name': ?name,
      'openApiToolsets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolsetOpenApiToolset>,
            List<Map<String, dynamic>>
          >(
            openApiToolsets,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolsetOpenApiToolset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      executionType: pulumi.decodeOptionalInput(
        map['executionType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openApiToolsets: pulumi.decodeOptionalInput(
        map['openApiToolsets'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolsetOpenApiToolset.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
