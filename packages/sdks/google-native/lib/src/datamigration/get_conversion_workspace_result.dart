// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_engine_info_response.dart';

/// Result data returned by getConversionWorkspace.
class const GetConversionWorkspaceResult({
  /// The timestamp when the workspace resource was created.
  final String? createTime,

  /// The destination engine details.
  final DatabaseEngineInfoResponse? destination,

  /// Optional. The display name for the workspace.
  final String? displayName,

  /// Optional. A generic list of settings for the workspace. The settings are database pair dependant and can indicate default behavior for the mapping rules engine or turn on or off specific features. Such examples can be: convert_foreign_key_to_interleave=true, skip_triggers=false, ignore_non_table_synonyms=true
  final Map<String, String>? globalSettings,

  /// Whether the workspace has uncommitted changes (changes which were made after the workspace was committed).
  final bool? hasUncommittedChanges,

  /// The latest commit ID.
  final String? latestCommitId,

  /// The timestamp when the workspace was committed.
  final String? latestCommitTime,

  /// Full name of the workspace resource, in the form of: projects/{project}/locations/{location}/conversionWorkspaces/{conversion_workspace}.
  final String? name,

  /// The source engine details.
  final DatabaseEngineInfoResponse? source,

  /// The timestamp when the workspace resource was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'destination': ?destination?.toMap(),
      'displayName': ?displayName,
      'globalSettings': ?globalSettings,
      'hasUncommittedChanges': ?hasUncommittedChanges,
      'latestCommitId': ?latestCommitId,
      'latestCommitTime': ?latestCommitTime,
      'name': ?name,
      'source': ?source?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        DatabaseEngineInfoResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      globalSettings: pulumi.decodeOptional(
        map['globalSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hasUncommittedChanges: pulumi.decodeOptional(
        map['hasUncommittedChanges'],
        pulumi.decodeBool,
      ),
      latestCommitId: pulumi.decodeOptional(
        map['latestCommitId'],
        pulumi.decodeString,
      ),
      latestCommitTime: pulumi.decodeOptional(
        map['latestCommitTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeNullableObject(
        map['source'],
        DatabaseEngineInfoResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
