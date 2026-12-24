// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_content_notebook_response.dart';
import 'google_cloud_dataplex_v1_content_sql_script_response.dart';

/// Result data returned by getContentitem.
class const GetContentitemResult({
  /// Content creation time.
  final String? createTime,

  /// Content data in string format.
  final String? dataText,

  /// Optional. Description of the content.
  final String? description,

  /// Optional. User defined labels for the content.
  final Map<String, String>? labels,

  /// The relative resource name of the content, of the form: projects/{project_id}/locations/{location_id}/lakes/{lake_id}/content/{content_id}
  final String? name,

  /// Notebook related configurations.
  final GoogleCloudDataplexV1ContentNotebookResponse? notebook,

  /// The path for the Content file, represented as directory structure. Unique within a lake. Limited to alphanumerics, hyphens, underscores, dots and slashes.
  final String? path,

  /// Sql Script related configurations.
  final GoogleCloudDataplexV1ContentSqlScriptResponse? sqlScript,

  /// System generated globally unique ID for the content. This ID will be different if the content is deleted and re-created with the same name.
  final String? uid,

  /// The time when the content was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataText': ?dataText,
      'description': ?description,
      'labels': ?labels,
      'name': ?name,
      'notebook': ?notebook?.toMap(),
      'path': ?path,
      'sqlScript': ?sqlScript?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataText: pulumi.decodeOptional(map['dataText'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notebook: pulumi.decodeNullableObject(
        map['notebook'],
        GoogleCloudDataplexV1ContentNotebookResponse.fromMap,
      ),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      sqlScript: pulumi.decodeNullableObject(
        map['sqlScript'],
        GoogleCloudDataplexV1ContentSqlScriptResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
