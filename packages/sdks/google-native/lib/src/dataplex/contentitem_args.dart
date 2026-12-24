// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_content_notebook.dart';
import 'google_cloud_dataplex_v1_content_sql_script.dart';

/// {@template pulumi_dataplex_v1_contentitem_args_doc}
/// The set of arguments for Contentitem.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_contentitem_args_doc}
class const ContentitemArgs({
  /// Content data in string format.
  required final pulumi.Input<String> dataText,

  /// Optional. Description of the content.
  final pulumi.Input<String?>? description,

  /// Optional. User defined labels for the content.
  final pulumi.Input<Map<String, String>?>? labels,
  required final pulumi.Input<String> lakeId,
  final pulumi.Input<String?>? location,

  /// Notebook related configurations.
  final pulumi.Input<GoogleCloudDataplexV1ContentNotebook?>? notebook,

  /// The path for the Content file, represented as directory structure. Unique within a lake. Limited to alphanumerics, hyphens, underscores, dots and slashes.
  required final pulumi.Input<String> path,
  final pulumi.Input<String?>? project,

  /// Sql Script related configurations.
  final pulumi.Input<GoogleCloudDataplexV1ContentSqlScript?>? sqlScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataText': dataText,
      'description': ?description,
      'labels': ?labels,
      'lakeId': lakeId,
      'location': ?location,
      'notebook':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1ContentNotebook,
            Map<String, dynamic>
          >(notebook, (value) => value.toMap()),
      'path': path,
      'project': ?project,
      'sqlScript':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1ContentSqlScript,
            Map<String, dynamic>
          >(sqlScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataText: pulumi.decodeInput(map['dataText'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lakeId: pulumi.decodeInput(map['lakeId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      notebook: pulumi.decodeOptionalObjectInput(
        map['notebook'],
        GoogleCloudDataplexV1ContentNotebook.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sqlScript: pulumi.decodeOptionalObjectInput(
        map['sqlScript'],
        GoogleCloudDataplexV1ContentSqlScript.fromMap,
      ),
    );
  }
}
