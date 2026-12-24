// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_assignment.dart';

/// {@template pulumi_apicenter_metadata_schema_args_doc}
/// The set of arguments for MetadataSchema.
/// {@endtemplate}
/// {@macro pulumi_apicenter_metadata_schema_args_doc}
class const MetadataSchemaArgs({
  /// The assignees
  final pulumi.Input<List<MetadataAssignment>?>? assignedTo,

  /// The name of the metadata schema.
  final pulumi.Input<String?>? metadataSchemaName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The schema defining the type.
  required final pulumi.Input<String> schema,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedTo':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetadataAssignment>,
            List<Map<String, dynamic>>
          >(
            assignedTo,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadataSchemaName': ?metadataSchemaName,
      'resourceGroupName': resourceGroupName,
      'schema': schema,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedTo: pulumi.decodeOptionalInput(
        map['assignedTo'],
        (value) => pulumi.decodeObjectList(value, MetadataAssignment.fromMap),
      ),
      metadataSchemaName: pulumi.decodeOptionalInput(
        map['metadataSchemaName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
