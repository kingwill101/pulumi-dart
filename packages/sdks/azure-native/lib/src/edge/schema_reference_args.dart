// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_reference_properties.dart';

/// {@template pulumi_edge_schema_reference_args_doc}
/// The set of arguments for SchemaReference.
/// {@endtemplate}
/// {@macro pulumi_edge_schema_reference_args_doc}
class const SchemaReferenceArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<SchemaReferenceProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the SchemaReference
  final pulumi.Input<String?>? schemaReferenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaReferenceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
      'schemaReferenceName': ?schemaReferenceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SchemaReferenceProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      schemaReferenceName: pulumi.decodeOptionalInput(
        map['schemaReferenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
