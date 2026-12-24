// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_permissions_data_cells_filter.dart';
import 'get_permissions_data_location.dart';
import 'get_permissions_database.dart';
import 'get_permissions_lf_tag.dart';
import 'get_permissions_lf_tag_policy.dart';
import 'get_permissions_table.dart';
import 'get_permissions_table_with_columns.dart';

/// Result data returned by getPermissions.
class const GetPermissionsResult({
  final String? catalogId,
  final bool? catalogResource,
  final GetPermissionsDataCellsFilter? dataCellsFilter,
  final GetPermissionsDataLocation? dataLocation,
  final GetPermissionsDatabase? database,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final GetPermissionsLfTag? lfTag,
  final GetPermissionsLfTagPolicy? lfTagPolicy,

  /// List of permissions granted to the principal. For details on permissions, see [Lake Formation Permissions Reference](https://docs.aws.amazon.com/lake-formation/latest/dg/lf-permissions-reference.html).
  final List<String>? permissions,

  /// Subset of `permissions` which the principal can pass.
  final List<String>? permissionsWithGrantOptions,
  final String? principal,
  final String? region,
  final GetPermissionsTable? table,
  final GetPermissionsTableWithColumns? tableWithColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'catalogResource': ?catalogResource,
      'dataCellsFilter': ?dataCellsFilter?.toMap(),
      'dataLocation': ?dataLocation?.toMap(),
      'database': ?database?.toMap(),
      'id': ?id,
      'lfTag': ?lfTag?.toMap(),
      'lfTagPolicy': ?lfTagPolicy?.toMap(),
      'permissions': ?permissions,
      'permissionsWithGrantOptions': ?permissionsWithGrantOptions,
      'principal': ?principal,
      'region': ?region,
      'table': ?table?.toMap(),
      'tableWithColumns': ?tableWithColumns?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptional(map['catalogId'], pulumi.decodeString),
      catalogResource: pulumi.decodeOptional(
        map['catalogResource'],
        pulumi.decodeBool,
      ),
      dataCellsFilter: pulumi.decodeNullableObject(
        map['dataCellsFilter'],
        GetPermissionsDataCellsFilter.fromMap,
      ),
      dataLocation: pulumi.decodeNullableObject(
        map['dataLocation'],
        GetPermissionsDataLocation.fromMap,
      ),
      database: pulumi.decodeNullableObject(
        map['database'],
        GetPermissionsDatabase.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lfTag: pulumi.decodeNullableObject(
        map['lfTag'],
        GetPermissionsLfTag.fromMap,
      ),
      lfTagPolicy: pulumi.decodeNullableObject(
        map['lfTagPolicy'],
        GetPermissionsLfTagPolicy.fromMap,
      ),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissionsWithGrantOptions: pulumi.decodeOptional(
        map['permissionsWithGrantOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principal: pulumi.decodeOptional(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      table: pulumi.decodeNullableObject(
        map['table'],
        GetPermissionsTable.fromMap,
      ),
      tableWithColumns: pulumi.decodeNullableObject(
        map['tableWithColumns'],
        GetPermissionsTableWithColumns.fromMap,
      ),
    );
  }
}
