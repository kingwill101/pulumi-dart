// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permissions_data_cells_filter.dart';
import 'permissions_data_location.dart';
import 'permissions_database.dart';
import 'permissions_lf_tag.dart';
import 'permissions_lf_tag_policy.dart';
import 'permissions_table.dart';
import 'permissions_table_with_columns.dart';

/// {@template pulumi_lakeformation_permissions_permissions_args_doc}
/// The set of arguments for Permissions.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_permissions_permissions_args_doc}
class const PermissionsArgs({
  /// Identifier for the Data Catalog. By default, the account ID. The Data Catalog is the persistent metadata store. It contains database definitions, table definitions, and other control information to manage your Lake Formation environment.
  final pulumi.Input<String?>? catalogId,

  /// Whether the permissions are to be granted for the Data Catalog. Defaults to `false`.
  final pulumi.Input<bool?>? catalogResource,

  /// Configuration block for a data cells filter resource. Detailed below.
  final pulumi.Input<PermissionsDataCellsFilter?>? dataCellsFilter,

  /// Configuration block for a data location resource. Detailed below.
  final pulumi.Input<PermissionsDataLocation?>? dataLocation,

  /// Configuration block for a database resource. Detailed below.
  final pulumi.Input<PermissionsDatabase?>? database,

  /// Configuration block for an LF-tag resource. Detailed below.
  final pulumi.Input<PermissionsLfTag?>? lfTag,

  /// Configuration block for an LF-tag policy resource. Detailed below.
  final pulumi.Input<PermissionsLfTagPolicy?>? lfTagPolicy,

  /// List of permissions granted to the principal. Valid values may include `ALL`, `ALTER`, `ASSOCIATE`, `CREATE_DATABASE`, `CREATE_TABLE`, `DATA_LOCATION_ACCESS`, `DELETE`, `DESCRIBE`, `DROP`, `INSERT`, and `SELECT`. For details on each permission, see [Lake Formation Permissions Reference](https://docs.aws.amazon.com/lake-formation/latest/dg/lf-permissions-reference.html).
  required final pulumi.Input<List<String>> permissions,

  /// Subset of `permissions` which the principal can pass.
  final pulumi.Input<List<String>?>? permissionsWithGrantOptions,

  /// Principal to be granted the permissions on the resource. Supported principals include `IAM_ALLOWED_PRINCIPALS` (see Default Behavior and `IAMAllowedPrincipals` above), IAM roles, users, groups, Federated Users, SAML groups and users, QuickSight groups, OUs, and organizations as well as AWS account IDs for cross-account permissions. For more information, see [Lake Formation Permissions Reference](https://docs.aws.amazon.com/lake-formation/latest/dg/lf-permissions-reference.html).
  ///
  /// &gt; **NOTE:** We highly recommend that the `principal` _NOT_ be a Lake Formation administrator (granted using `aws.lakeformation.DataLakeSettings`). The entity (e.g., IAM role) running the deployment will most likely need to be a Lake Formation administrator. As such, the entity will have implicit permissions and does not need permissions granted through this resource.
  ///
  /// One of the following is required:
  required final pulumi.Input<String> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for a table resource. Detailed below.
  final pulumi.Input<PermissionsTable?>? table,

  /// Configuration block for a table with columns resource. Detailed below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<PermissionsTableWithColumns?>? tableWithColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'catalogResource': ?catalogResource,
      'dataCellsFilter':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsDataCellsFilter,
            Map<String, dynamic>
          >(dataCellsFilter, (value) => value.toMap()),
      'dataLocation':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsDataLocation,
            Map<String, dynamic>
          >(dataLocation, (value) => value.toMap()),
      'database':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsDatabase,
            Map<String, dynamic>
          >(database, (value) => value.toMap()),
      'lfTag':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsLfTag,
            Map<String, dynamic>
          >(lfTag, (value) => value.toMap()),
      'lfTagPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsLfTagPolicy,
            Map<String, dynamic>
          >(lfTagPolicy, (value) => value.toMap()),
      'permissions': permissions,
      'permissionsWithGrantOptions': ?permissionsWithGrantOptions,
      'principal': principal,
      'region': ?region,
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
      'tableWithColumns':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsTableWithColumns,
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
        PermissionsDataCellsFilter.fromMap,
      ),
      dataLocation: pulumi.decodeOptionalObjectInput(
        map['dataLocation'],
        PermissionsDataLocation.fromMap,
      ),
      database: pulumi.decodeOptionalObjectInput(
        map['database'],
        PermissionsDatabase.fromMap,
      ),
      lfTag: pulumi.decodeOptionalObjectInput(
        map['lfTag'],
        PermissionsLfTag.fromMap,
      ),
      lfTagPolicy: pulumi.decodeOptionalObjectInput(
        map['lfTagPolicy'],
        PermissionsLfTagPolicy.fromMap,
      ),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissionsWithGrantOptions: pulumi.decodeOptionalInput(
        map['permissionsWithGrantOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        PermissionsTable.fromMap,
      ),
      tableWithColumns: pulumi.decodeOptionalObjectInput(
        map['tableWithColumns'],
        PermissionsTableWithColumns.fromMap,
      ),
    );
  }
}
