// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_column_set_value_response.dart';
import 'convert_row_id_to_column_response.dart';
import 'entity_move_response.dart';
import 'filter_table_columns_response.dart';
import 'mapping_rule_filter_response.dart';
import 'multi_column_datatype_change_response.dart';
import 'multi_entity_rename_response.dart';
import 'set_table_primary_key_response.dart';
import 'single_column_change_response.dart';
import 'single_entity_rename_response.dart';
import 'single_package_change_response.dart';
import 'source_sql_change_response.dart';

/// Result data returned by getMappingRule.
class const GetMappingRuleResult({
  /// Optional. Rule to specify how the data contained in a column should be transformed (such as trimmed, rounded, etc) provided that the data meets certain criteria.
  final ConditionalColumnSetValueResponse? conditionalColumnSetValue,

  /// Optional. Rule to specify how multiple tables should be converted with an additional rowid column.
  final ConvertRowIdToColumnResponse? convertRowidColumn,

  /// Optional. A human readable name
  final String? displayName,

  /// Optional. Rule to specify how multiple entities should be relocated into a different schema.
  final EntityMoveResponse? entityMove,

  /// The rule filter
  final MappingRuleFilterResponse? filter,

  /// Optional. Rule to specify the list of columns to include or exclude from a table.
  final FilterTableColumnsResponse? filterTableColumns,

  /// Optional. Rule to specify how multiple columns should be converted to a different data type.
  final MultiColumnDatatypeChangeResponse? multiColumnDataTypeChange,

  /// Optional. Rule to specify how multiple entities should be renamed.
  final MultiEntityRenameResponse? multiEntityRename,

  /// Full name of the mapping rule resource, in the form of: projects/{project}/locations/{location}/conversionWorkspaces/{set}/mappingRule/{rule}.
  final String? name,

  /// The timestamp that the revision was created.
  final String? revisionCreateTime,

  /// The revision ID of the mapping rule. A new revision is committed whenever the mapping rule is changed in any way. The format is an 8-character hexadecimal string.
  final String? revisionId,

  /// The order in which the rule is applied. Lower order rules are applied before higher value rules so they may end up being overridden.
  final String? ruleOrder,

  /// The rule scope
  final String? ruleScope,

  /// Optional. Rule to specify the primary key for a table
  final SetTablePrimaryKeyResponse? setTablePrimaryKey,

  /// Optional. Rule to specify how a single column is converted.
  final SingleColumnChangeResponse? singleColumnChange,

  /// Optional. Rule to specify how a single entity should be renamed.
  final SingleEntityRenameResponse? singleEntityRename,

  /// Optional. Rule to specify how a single package is converted.
  final SinglePackageChangeResponse? singlePackageChange,

  /// Optional. Rule to change the sql code for an entity, for example, function, procedure.
  final SourceSqlChangeResponse? sourceSqlChange,

  /// Optional. The mapping rule state
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalColumnSetValue': ?conditionalColumnSetValue?.toMap(),
      'convertRowidColumn': ?convertRowidColumn?.toMap(),
      'displayName': ?displayName,
      'entityMove': ?entityMove?.toMap(),
      'filter': ?filter?.toMap(),
      'filterTableColumns': ?filterTableColumns?.toMap(),
      'multiColumnDataTypeChange': ?multiColumnDataTypeChange?.toMap(),
      'multiEntityRename': ?multiEntityRename?.toMap(),
      'name': ?name,
      'revisionCreateTime': ?revisionCreateTime,
      'revisionId': ?revisionId,
      'ruleOrder': ?ruleOrder,
      'ruleScope': ?ruleScope,
      'setTablePrimaryKey': ?setTablePrimaryKey?.toMap(),
      'singleColumnChange': ?singleColumnChange?.toMap(),
      'singleEntityRename': ?singleEntityRename?.toMap(),
      'singlePackageChange': ?singlePackageChange?.toMap(),
      'sourceSqlChange': ?sourceSqlChange?.toMap(),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalColumnSetValue: pulumi.decodeNullableObject(
        map['conditionalColumnSetValue'],
        ConditionalColumnSetValueResponse.fromMap,
      ),
      convertRowidColumn: pulumi.decodeNullableObject(
        map['convertRowidColumn'],
        ConvertRowIdToColumnResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      entityMove: pulumi.decodeNullableObject(
        map['entityMove'],
        EntityMoveResponse.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        MappingRuleFilterResponse.fromMap,
      ),
      filterTableColumns: pulumi.decodeNullableObject(
        map['filterTableColumns'],
        FilterTableColumnsResponse.fromMap,
      ),
      multiColumnDataTypeChange: pulumi.decodeNullableObject(
        map['multiColumnDataTypeChange'],
        MultiColumnDatatypeChangeResponse.fromMap,
      ),
      multiEntityRename: pulumi.decodeNullableObject(
        map['multiEntityRename'],
        MultiEntityRenameResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      revisionCreateTime: pulumi.decodeOptional(
        map['revisionCreateTime'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      ruleOrder: pulumi.decodeOptional(map['ruleOrder'], pulumi.decodeString),
      ruleScope: pulumi.decodeOptional(map['ruleScope'], pulumi.decodeString),
      setTablePrimaryKey: pulumi.decodeNullableObject(
        map['setTablePrimaryKey'],
        SetTablePrimaryKeyResponse.fromMap,
      ),
      singleColumnChange: pulumi.decodeNullableObject(
        map['singleColumnChange'],
        SingleColumnChangeResponse.fromMap,
      ),
      singleEntityRename: pulumi.decodeNullableObject(
        map['singleEntityRename'],
        SingleEntityRenameResponse.fromMap,
      ),
      singlePackageChange: pulumi.decodeNullableObject(
        map['singlePackageChange'],
        SinglePackageChangeResponse.fromMap,
      ),
      sourceSqlChange: pulumi.decodeNullableObject(
        map['sourceSqlChange'],
        SourceSqlChangeResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
