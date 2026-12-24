// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_content_type_args_doc}
/// The set of arguments for ContentType.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_content_type_args_doc}
class const ContentTypeArgs({
  /// Content type identifier.
  final pulumi.Input<String?>? contentTypeId,

  /// Content type description.
  final pulumi.Input<String?>? description,

  /// Content type identifier
  final pulumi.Input<String?>? id,

  /// Content type name. Must be 1 to 250 characters long.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Content type schema.
  final pulumi.Input<dynamic>? schema,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Content type version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentTypeId': ?contentTypeId,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'schema': ?schema,
      'serviceName': serviceName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentTypeId: pulumi.decodeOptionalInput(
        map['contentTypeId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
