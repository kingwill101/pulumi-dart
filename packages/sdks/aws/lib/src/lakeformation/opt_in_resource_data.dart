// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opt_in_resource_data_catalog.dart';
import 'opt_in_resource_data_data_cells_filter.dart';
import 'opt_in_resource_data_data_location.dart';
import 'opt_in_resource_data_database.dart';
import 'opt_in_resource_data_lf_tag.dart';
import 'opt_in_resource_data_lf_tag_expression.dart';
import 'opt_in_resource_data_lf_tag_policy.dart';
import 'opt_in_resource_data_table.dart';
import 'opt_in_resource_data_table_with_columns.dart';

class const OptInResourceData({
  /// Identifier for the Data Catalog. By default, the account ID. The Data Catalog is the persistent metadata store. It contains database definitions, table definitions, and other control information to manage your Lake Formation environment. See `catalog` Block for more details.
  final pulumi.Input<List<OptInResourceDataCatalog>?>? catalogs,

  /// Data cell filter. See `dataCellsFilter` Block for more details.
  final pulumi.Input<List<OptInResourceDataDataCellsFilter>?>? dataCellsFilters,

  /// Location of an Amazon S3 path where permissions are granted or revoked. See `dataLocation` Block for more details.
  final pulumi.Input<List<OptInResourceDataDataLocation>?>? dataLocations,

  /// Database for the resource. Unique to the Data Catalog. A database is a set of associated table definitions organized into a logical group. You can Grant and Revoke database permissions to a principal. See `database` Block for more details.
  final pulumi.Input<OptInResourceDataDatabase?>? database,

  /// LF-tag key and values attached to a resource.
  final pulumi.Input<OptInResourceDataLfTag?>? lfTag,

  /// Logical expression composed of one or more LF-Tag key:value pairs. See `lfTagExpression` Block for more details.
  final pulumi.Input<List<OptInResourceDataLfTagExpression>?>? lfTagExpressions,

  /// List of LF-Tag conditions or saved LF-Tag expressions that define a resource's LF-Tag policy. See `lfTagPolicy` Block for more details.
  final pulumi.Input<List<OptInResourceDataLfTagPolicy>?>? lfTagPolicies,

  /// Table for the resource. A table is a metadata definition that represents your data. You can Grant and Revoke table privileges to a principal. See `table` Block for more details.
  final pulumi.Input<OptInResourceDataTable?>? table,

  /// Table with columns for the resource. A principal with permissions to this resource can select metadata from the columns of a table in the Data Catalog and the underlying data in Amazon S3. See `tableWithColumns` Block for more details.
  final pulumi.Input<OptInResourceDataTableWithColumns?>? tableWithColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInResourceDataCatalog>,
            List<Map<String, dynamic>>
          >(
            catalogs,
            (value) =>
                pulumi.Input.encodeList<
                  OptInResourceDataCatalog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataCellsFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInResourceDataDataCellsFilter>,
            List<Map<String, dynamic>>
          >(
            dataCellsFilters,
            (value) =>
                pulumi.Input.encodeList<
                  OptInResourceDataDataCellsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInResourceDataDataLocation>,
            List<Map<String, dynamic>>
          >(
            dataLocations,
            (value) =>
                pulumi.Input.encodeList<
                  OptInResourceDataDataLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'database':
          ?pulumi.Input.mapOptionalInputValue<
            OptInResourceDataDatabase,
            Map<String, dynamic>
          >(database, (value) => value.toMap()),
      'lfTag':
          ?pulumi.Input.mapOptionalInputValue<
            OptInResourceDataLfTag,
            Map<String, dynamic>
          >(lfTag, (value) => value.toMap()),
      'lfTagExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInResourceDataLfTagExpression>,
            List<Map<String, dynamic>>
          >(
            lfTagExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  OptInResourceDataLfTagExpression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lfTagPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptInResourceDataLfTagPolicy>,
            List<Map<String, dynamic>>
          >(
            lfTagPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  OptInResourceDataLfTagPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table':
          ?pulumi.Input.mapOptionalInputValue<
            OptInResourceDataTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
      'tableWithColumns':
          ?pulumi.Input.mapOptionalInputValue<
            OptInResourceDataTableWithColumns,
            Map<String, dynamic>
          >(tableWithColumns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogs: pulumi.decodeOptionalInput(
        map['catalogs'],
        (value) =>
            pulumi.decodeObjectList(value, OptInResourceDataCatalog.fromMap),
      ),
      dataCellsFilters: pulumi.decodeOptionalInput(
        map['dataCellsFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          OptInResourceDataDataCellsFilter.fromMap,
        ),
      ),
      dataLocations: pulumi.decodeOptionalInput(
        map['dataLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          OptInResourceDataDataLocation.fromMap,
        ),
      ),
      database: pulumi.decodeOptionalObjectInput(
        map['database'],
        OptInResourceDataDatabase.fromMap,
      ),
      lfTag: pulumi.decodeOptionalObjectInput(
        map['lfTag'],
        OptInResourceDataLfTag.fromMap,
      ),
      lfTagExpressions: pulumi.decodeOptionalInput(
        map['lfTagExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          OptInResourceDataLfTagExpression.fromMap,
        ),
      ),
      lfTagPolicies: pulumi.decodeOptionalInput(
        map['lfTagPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          OptInResourceDataLfTagPolicy.fromMap,
        ),
      ),
      table: pulumi.decodeOptionalObjectInput(
        map['table'],
        OptInResourceDataTable.fromMap,
      ),
      tableWithColumns: pulumi.decodeOptionalObjectInput(
        map['tableWithColumns'],
        OptInResourceDataTableWithColumns.fromMap,
      ),
    );
  }
}
