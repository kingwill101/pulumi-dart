// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_namespace_schema_group_namespace_schema_group_args_doc}
/// The set of arguments for NamespaceSchemaGroup.
/// {@endtemplate}
/// {@macro pulumi_eventhub_namespace_schema_group_namespace_schema_group_args_doc}
class const NamespaceSchemaGroupArgs({
  /// Specifies the name of this schema group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the EventHub Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceId,

  /// Specifies the compatibility of this schema group. Possible values are `None`, `Backward`, `Forward`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> schemaCompatibility,

  /// Specifies the Type of this schema group. Possible values are `Avro`, `Unknown` and `Json`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `schemaType` is specified as `Json`, `schemaCompatibility` must be set to `None`.
  required final pulumi.Input<String> schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'namespaceId': namespaceId,
      'schemaCompatibility': schemaCompatibility,
      'schemaType': schemaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      schemaCompatibility: pulumi.decodeInput(
        map['schemaCompatibility'],
        pulumi.decodeString,
      ),
      schemaType: pulumi.decodeInput(map['schemaType'], pulumi.decodeString),
    );
  }
}
