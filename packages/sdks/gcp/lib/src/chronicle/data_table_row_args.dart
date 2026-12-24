// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chronicle_data_table_row_data_table_row_args_doc}
/// The set of arguments for DataTableRow.
/// {@endtemplate}
/// {@macro pulumi_chronicle_data_table_row_data_table_row_args_doc}
class const DataTableRowArgs({
  /// The ID of the parent DataTable.
  required final pulumi.Input<String> dataTableId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Chronicle instance ID.
  required final pulumi.Input<String> instance,

  /// The GCP location of the Chronicle instance.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// User-provided TTL of the data table row.
  final pulumi.Input<String?>? rowTimeToLive,

  /// All column values for a single row. The values should be in the same order
  /// as the columns of the data tables.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTableId': dataTableId,
      'deletionPolicy': ?deletionPolicy,
      'instance': instance,
      'location': location,
      'project': ?project,
      'rowTimeToLive': ?rowTimeToLive,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTableId: pulumi.decodeInput(map['dataTableId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rowTimeToLive: pulumi.decodeOptionalInput(
        map['rowTimeToLive'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
