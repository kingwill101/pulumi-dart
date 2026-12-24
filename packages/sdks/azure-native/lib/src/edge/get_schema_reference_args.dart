// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_schema_reference_args_doc}
/// Arguments for getSchemaReference.
/// {@endtemplate}
/// {@macro pulumi_edge_get_schema_reference_args_doc}
class const GetSchemaReferenceArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the SchemaReference
  required final pulumi.Input<String> schemaReferenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceUri': resourceUri,
      'schemaReferenceName': schemaReferenceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      schemaReferenceName: pulumi.decodeInput(
        map['schemaReferenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
