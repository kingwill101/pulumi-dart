// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_list_list_schema_args_doc}
/// Arguments for listListSchema.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_list_list_schema_args_doc}
class const ListListSchemaArgs({
  /// Connection ID associated with this schema
  final pulumi.Input<String?>? connectionId,

  /// Content of the schema
  final pulumi.Input<String?>? content,

  /// The direction of the schema.
  final pulumi.Input<dynamic>? direction,

  /// ID associated with this schema
  final pulumi.Input<String?>? id,

  /// Name of the schema
  final pulumi.Input<String?>? name,

  /// The name for the pipeline that is to be requested.
  required final pulumi.Input<String> pipelineName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Schema Type
  final pulumi.Input<dynamic>? schemaType,

  /// Uri containing SAS token for the zipped schema
  final pulumi.Input<String?>? schemaUri,

  /// Status of the schema
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': ?connectionId,
      'content': ?content,
      'direction': ?direction,
      'id': ?id,
      'name': ?name,
      'pipelineName': pipelineName,
      'resourceGroupName': resourceGroupName,
      'schemaType': ?schemaType,
      'schemaUri': ?schemaUri,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(map['direction'], (value) => value),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipelineName: pulumi.decodeInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeOptionalInput(
        map['schemaType'],
        (value) => value,
      ),
      schemaUri: pulumi.decodeOptionalInput(
        map['schemaUri'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
