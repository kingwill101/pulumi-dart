// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discoveryengine_schema_schema_args_doc}
/// The set of arguments for Schema.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_schema_schema_args_doc}
class const SchemaArgs({
  /// The unique id of the data store.
  required final pulumi.Input<String> dataStoreId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The JSON representation of the schema.
  /// Changes are applied in place and must be backward compatible: existing fields
  /// can't be removed or have their type changed. Updating the schema triggers
  /// reindexing of all documents in the data store, which can take hours for large
  /// data stores and may incur costs. See
  /// [Update a schema for structured data](https://cloud.google.com/generative-ai-app-builder/docs/update-schemas)
  /// for details.
  final pulumi.Input<String?>? jsonSchema,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The unique id of the schema.
  required final pulumi.Input<String> schemaId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreId': dataStoreId,
      'deletionPolicy': ?deletionPolicy,
      'jsonSchema': ?jsonSchema,
      'location': location,
      'project': ?project,
      'schemaId': schemaId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      jsonSchema: pulumi.decodeOptionalInput(
        map['jsonSchema'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
    );
  }
}
