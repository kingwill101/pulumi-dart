// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_permissions_data_cells_filter.dart';
import 'get_permissions_data_location.dart';
import 'get_permissions_database.dart';
import 'get_permissions_lf_tag.dart';
import 'get_permissions_lf_tag_policy.dart';
import 'get_permissions_table.dart';
import 'get_permissions_table_with_columns.dart';

/// {@template pulumi_lakeformation_get_permissions_get_permissions_args_doc}
/// Arguments for getPermissions.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_get_permissions_get_permissions_args_doc}
class const GetPermissionsArgs({
  /// Identifier for the Data Catalog. By default, the account ID. The Data Catalog is the persistent metadata store. It contains database definitions, table definitions, and other control information to manage your Lake Formation environment.
  final pulumi.Input<String?>? catalogId,

  /// Whether the permissions are to be granted for the Data Catalog. Defaults to `false`.
  final pulumi.Input<bool?>? catalogResource,

  /// Configuration block for a data cells filter resource. Detailed below.
  final pulumi.Input<GetPermissionsDataCellsFilter?>? dataCellsFilter,

  /// Configuration block for a data location resource. Detailed below.
  final pulumi.Input<GetPermissionsDataLocation?>? dataLocation,

  /// Configuration block for a database resource. Detailed below.
  final pulumi.Input<GetPermissionsDatabase?>? database,

  /// Configuration block for an LF-tag resource. Detailed below.
  final pulumi.Input<GetPermissionsLfTag?>? lfTag,

  /// Configuration block for an LF-tag policy resource. Detailed below.
  final pulumi.Input<GetPermissionsLfTagPolicy?>? lfTagPolicy,

  /// Principal to be granted the permissions on the resource. Supported principals are IAM users or IAM roles.
  ///
  /// One of the following is required:
  required final pulumi.Input<String> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for a table resource. Detailed below.
  final pulumi.Input<GetPermissionsTable?>? table,

  /// Configuration block for a table with columns resource. Detailed below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<GetPermissionsTableWithColumns?>? tableWithColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'catalogResource': ?catalogResource,
      'dataCellsFilter':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsDataCellsFilter,
            Map<String, dynamic>
          >(dataCellsFilter, (value) => value.toMap()),
      'dataLocation':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsDataLocation,
            Map<String, dynamic>
          >(dataLocation, (value) => value.toMap()),
      'database':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsDatabase,
            Map<String, dynamic>
          >(database, (value) => value.toMap()),
      'lfTag':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsLfTag,
            Map<String, dynamic>
          >(lfTag, (value) => value.toMap()),
      'lfTagPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsLfTagPolicy,
            Map<String, dynamic>
          >(lfTagPolicy, (value) => value.toMap()),
      'principal': principal,
      'region': ?region,
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
      'tableWithColumns':
          ?pulumi.Input.mapOptionalInputValue<
            GetPermissionsTableWithColumns,
            Map<String, dynamic>
          >(tableWithColumns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      catalogResource: pulumi.decodeOptionalInput(
        map['catalogResource'],
        pulumi.decodeBool,
      ),
      dataCellsFilter: pulumi.decodeOptionalObjectInput(
        map['dataCellsFilter'],
        GetPermissionsDataCellsFilter.fromMap,
      ),
      dataLocation: pulumi.decodeOptionalObjectInput(
        map['dataLocation'],
        GetPermissionsDataLocation.fromMap,
      ),
      database: pulumi.decodeOptionalObjectInput(
        map['database'],
        GetPermissionsDatabase.fromMap,
      ),
      lfTag: pulumi.decodeOptionalObjectInput(
        map['lfTag'],
        GetPermissionsLfTag.fromMap,
      ),
      lfTagPolicy: pulumi.decodeOptionalObjectInput(
        map['lfTagPolicy'],
        GetPermissionsLfTagPolicy.fromMap,
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        GetPermissionsTable.fromMap,
      ),
      tableWithColumns: pulumi.decodeOptionalObjectInput(
        map['tableWithColumns'],
        GetPermissionsTableWithColumns.fromMap,
      ),
    );
  }
}
