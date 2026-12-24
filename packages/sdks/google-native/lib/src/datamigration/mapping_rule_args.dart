// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_column_set_value.dart';
import 'convert_row_id_to_column.dart';
import 'entity_move.dart';
import 'filter_table_columns.dart';
import 'mapping_rule_filter.dart';
import 'mapping_rule_rule_scope.dart';
import 'mapping_rule_state.dart';
import 'multi_column_datatype_change.dart';
import 'multi_entity_rename.dart';
import 'set_table_primary_key.dart';
import 'single_column_change.dart';
import 'single_entity_rename.dart';
import 'single_package_change.dart';
import 'source_sql_change.dart';

/// {@template pulumi_datamigration_v1_mapping_rule_args_doc}
/// The set of arguments for MappingRule.
/// {@endtemplate}
/// {@macro pulumi_datamigration_v1_mapping_rule_args_doc}
class const MappingRuleArgs({
  /// Optional. Rule to specify how the data contained in a column should be transformed (such as trimmed, rounded, etc) provided that the data meets certain criteria.
  final pulumi.Input<ConditionalColumnSetValue?>? conditionalColumnSetValue,
  required final pulumi.Input<String> conversionWorkspaceId,

  /// Optional. Rule to specify how multiple tables should be converted with an additional rowid column.
  final pulumi.Input<ConvertRowIdToColumn?>? convertRowidColumn,

  /// Optional. A human readable name
  final pulumi.Input<String?>? displayName,

  /// Optional. Rule to specify how multiple entities should be relocated into a different schema.
  final pulumi.Input<EntityMove?>? entityMove,

  /// The rule filter
  required final pulumi.Input<MappingRuleFilter> filter,

  /// Optional. Rule to specify the list of columns to include or exclude from a table.
  final pulumi.Input<FilterTableColumns?>? filterTableColumns,
  final pulumi.Input<String?>? location,

  /// Required. The ID of the rule to create.
  required final pulumi.Input<String> mappingRuleId,

  /// Optional. Rule to specify how multiple columns should be converted to a different data type.
  final pulumi.Input<MultiColumnDatatypeChange?>? multiColumnDataTypeChange,

  /// Optional. Rule to specify how multiple entities should be renamed.
  final pulumi.Input<MultiEntityRename?>? multiEntityRename,

  /// Full name of the mapping rule resource, in the form of: projects/{project}/locations/{location}/conversionWorkspaces/{set}/mappingRule/{rule}.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// A unique ID used to identify the request. If the server receives two requests with the same ID, then the second request is ignored. It is recommended to always set this value to a UUID. The ID must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). The maximum length is 40 characters.
  final pulumi.Input<String?>? requestId,

  /// The order in which the rule is applied. Lower order rules are applied before higher value rules so they may end up being overridden.
  required final pulumi.Input<String> ruleOrder,

  /// The rule scope
  required final pulumi.Input<MappingRuleRuleScope> ruleScope,

  /// Optional. Rule to specify the primary key for a table
  final pulumi.Input<SetTablePrimaryKey?>? setTablePrimaryKey,

  /// Optional. Rule to specify how a single column is converted.
  final pulumi.Input<SingleColumnChange?>? singleColumnChange,

  /// Optional. Rule to specify how a single entity should be renamed.
  final pulumi.Input<SingleEntityRename?>? singleEntityRename,

  /// Optional. Rule to specify how a single package is converted.
  final pulumi.Input<SinglePackageChange?>? singlePackageChange,

  /// Optional. Rule to change the sql code for an entity, for example, function, procedure.
  final pulumi.Input<SourceSqlChange?>? sourceSqlChange,

  /// Optional. The mapping rule state
  final pulumi.Input<MappingRuleState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalColumnSetValue':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalColumnSetValue,
            Map<String, dynamic>
          >(conditionalColumnSetValue, (value) => value.toMap()),
      'conversionWorkspaceId': conversionWorkspaceId,
      'convertRowidColumn':
          ?pulumi.Input.mapOptionalInputValue<
            ConvertRowIdToColumn,
            Map<String, dynamic>
          >(convertRowidColumn, (value) => value.toMap()),
      'displayName': ?displayName,
      'entityMove':
          ?pulumi.Input.mapOptionalInputValue<EntityMove, Map<String, dynamic>>(
            entityMove,
            (value) => value.toMap(),
          ),
      'filter':
          pulumi.Input.mapInputValue<MappingRuleFilter, Map<String, dynamic>>(
            filter,
            (value) => value.toMap(),
          ),
      'filterTableColumns':
          ?pulumi.Input.mapOptionalInputValue<
            FilterTableColumns,
            Map<String, dynamic>
          >(filterTableColumns, (value) => value.toMap()),
      'location': ?location,
      'mappingRuleId': mappingRuleId,
      'multiColumnDataTypeChange':
          ?pulumi.Input.mapOptionalInputValue<
            MultiColumnDatatypeChange,
            Map<String, dynamic>
          >(multiColumnDataTypeChange, (value) => value.toMap()),
      'multiEntityRename':
          ?pulumi.Input.mapOptionalInputValue<
            MultiEntityRename,
            Map<String, dynamic>
          >(multiEntityRename, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'ruleOrder': ruleOrder,
      'ruleScope': pulumi.Input.mapInputValue<MappingRuleRuleScope, String>(
        ruleScope,
        (value) => value.wireValue,
      ),
      'setTablePrimaryKey':
          ?pulumi.Input.mapOptionalInputValue<
            SetTablePrimaryKey,
            Map<String, dynamic>
          >(setTablePrimaryKey, (value) => value.toMap()),
      'singleColumnChange':
          ?pulumi.Input.mapOptionalInputValue<
            SingleColumnChange,
            Map<String, dynamic>
          >(singleColumnChange, (value) => value.toMap()),
      'singleEntityRename':
          ?pulumi.Input.mapOptionalInputValue<
            SingleEntityRename,
            Map<String, dynamic>
          >(singleEntityRename, (value) => value.toMap()),
      'singlePackageChange':
          ?pulumi.Input.mapOptionalInputValue<
            SinglePackageChange,
            Map<String, dynamic>
          >(singlePackageChange, (value) => value.toMap()),
      'sourceSqlChange':
          ?pulumi.Input.mapOptionalInputValue<
            SourceSqlChange,
            Map<String, dynamic>
          >(sourceSqlChange, (value) => value.toMap()),
      'state': ?pulumi.Input.mapOptionalInputValue<MappingRuleState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalColumnSetValue: pulumi.decodeOptionalObjectInput(
        map['conditionalColumnSetValue'],
        ConditionalColumnSetValue.fromMap,
      ),
      conversionWorkspaceId: pulumi.decodeInput(
        map['conversionWorkspaceId'],
        pulumi.decodeString,
      ),
      convertRowidColumn: pulumi.decodeOptionalObjectInput(
        map['convertRowidColumn'],
        ConvertRowIdToColumn.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entityMove: pulumi.decodeOptionalObjectInput(
        map['entityMove'],
        EntityMove.fromMap,
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        MappingRuleFilter.fromMap,
      ),
      filterTableColumns: pulumi.decodeOptionalObjectInput(
        map['filterTableColumns'],
        FilterTableColumns.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mappingRuleId: pulumi.decodeInput(
        map['mappingRuleId'],
        pulumi.decodeString,
      ),
      multiColumnDataTypeChange: pulumi.decodeOptionalObjectInput(
        map['multiColumnDataTypeChange'],
        MultiColumnDatatypeChange.fromMap,
      ),
      multiEntityRename: pulumi.decodeOptionalObjectInput(
        map['multiEntityRename'],
        MultiEntityRename.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      ruleOrder: pulumi.decodeInput(map['ruleOrder'], pulumi.decodeString),
      ruleScope: pulumi.decodeEnumInput(
        map['ruleScope'],
        MappingRuleRuleScope.fromValue,
      ),
      setTablePrimaryKey: pulumi.decodeOptionalObjectInput(
        map['setTablePrimaryKey'],
        SetTablePrimaryKey.fromMap,
      ),
      singleColumnChange: pulumi.decodeOptionalObjectInput(
        map['singleColumnChange'],
        SingleColumnChange.fromMap,
      ),
      singleEntityRename: pulumi.decodeOptionalObjectInput(
        map['singleEntityRename'],
        SingleEntityRename.fromMap,
      ),
      singlePackageChange: pulumi.decodeOptionalObjectInput(
        map['singlePackageChange'],
        SinglePackageChange.fromMap,
      ),
      sourceSqlChange: pulumi.decodeOptionalObjectInput(
        map['sourceSqlChange'],
        SourceSqlChange.fromMap,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        MappingRuleState.fromValue,
      ),
    );
  }
}
