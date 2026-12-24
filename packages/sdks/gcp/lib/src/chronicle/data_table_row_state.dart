// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DataTableRow resources.
class const DataTableRowState({
  /// DataTableRow create time
  final pulumi.Input<String?>? createTime,

  /// The ID of the parent DataTable.
  final pulumi.Input<String?>? dataTableId,

  /// The ID of the DataTable Row.
  final pulumi.Input<String?>? dataTableRow,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Chronicle instance ID.
  final pulumi.Input<String?>? instance,

  /// The GCP location of the Chronicle instance.
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the data table row.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/dataTables/{data_table_id}/dataTableRows/{data_table_row}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// User-provided TTL of the data table row.
  final pulumi.Input<String?>? rowTimeToLive,

  /// DataTableRow update time
  final pulumi.Input<String?>? updateTime,

  /// All column values for a single row. The values should be in the same order
  /// as the columns of the data tables.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataTableId': ?dataTableId,
      'dataTableRow': ?dataTableRow,
      'deletionPolicy': ?deletionPolicy,
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rowTimeToLive': ?rowTimeToLive,
      'updateTime': ?updateTime,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataTableId: pulumi.decodeOptionalInput(
        map['dataTableId'],
        pulumi.decodeString,
      ),
      dataTableRow: pulumi.decodeOptionalInput(
        map['dataTableRow'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rowTimeToLive: pulumi.decodeOptionalInput(
        map['rowTimeToLive'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
