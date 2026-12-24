// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_table_partition_spec.dart';
import 'iceberg_table_schema.dart';
import 'iceberg_table_sort_order.dart';

/// {@template pulumi_biglake_iceberg_table_iceberg_table_args_doc}
/// The set of arguments for IcebergTable.
/// {@endtemplate}
/// {@macro pulumi_biglake_iceberg_table_iceberg_table_args_doc}
class const IcebergTableArgs({
  /// The name of the IcebergCatalog.
  required final pulumi.Input<String> catalog,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location of the table.
  final pulumi.Input<String?>? location,

  /// The name of the table.
  final pulumi.Input<String?>? name,

  /// The parent namespace of the table.
  required final pulumi.Input<String> namespace,

  /// The partition spec of the table.
  /// Structure is documented below.
  final pulumi.Input<IcebergTablePartitionSpec?>? partitionSpec,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// User-defined properties for the table.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The schema of the table.
  /// Structure is documented below.
  required final pulumi.Input<IcebergTableSchema> schema,

  /// The sort order of the table.
  /// Structure is documented below.
  final pulumi.Input<IcebergTableSortOrder?>? sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': catalog,
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'name': ?name,
      'namespace': namespace,
      'partitionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergTablePartitionSpec,
            Map<String, dynamic>
          >(partitionSpec, (value) => value.toMap()),
      'project': ?project,
      'properties': ?properties,
      'schema':
          pulumi.Input.mapInputValue<IcebergTableSchema, Map<String, dynamic>>(
            schema,
            (value) => value.toMap(),
          ),
      'sortOrder':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergTableSortOrder,
            Map<String, dynamic>
          >(sortOrder, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeInput(map['catalog'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      partitionSpec: pulumi.decodeOptionalObjectInput(
        map['partitionSpec'],
        IcebergTablePartitionSpec.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        IcebergTableSchema.fromMap,
      ),
      sortOrder: pulumi.decodeOptionalObjectInput(
        map['sortOrder'],
        IcebergTableSortOrder.fromMap,
      ),
    );
  }
}
