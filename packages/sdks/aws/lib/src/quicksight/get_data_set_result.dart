// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_column_group.dart';
import 'get_data_set_column_level_permission_rule.dart';
import 'get_data_set_data_set_usage_configuration.dart';
import 'get_data_set_field_folder.dart';
import 'get_data_set_logical_table_map.dart';
import 'get_data_set_permission.dart';
import 'get_data_set_physical_table_map.dart';
import 'get_data_set_row_level_permission_data_set.dart';
import 'get_data_set_row_level_permission_tag_configuration.dart';

/// Result data returned by getDataSet.
class const GetDataSetResult({
  final String? arn,
  final String? awsAccountId,
  final List<GetDataSetColumnGroup>? columnGroups,
  final List<GetDataSetColumnLevelPermissionRule>? columnLevelPermissionRules,
  final String? dataSetId,
  final List<GetDataSetDataSetUsageConfiguration>? dataSetUsageConfigurations,
  final List<GetDataSetFieldFolder>? fieldFolders,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? importMode,
  final List<GetDataSetLogicalTableMap>? logicalTableMaps,
  final String? name,
  final List<GetDataSetPermission>? permissions,
  final List<GetDataSetPhysicalTableMap>? physicalTableMaps,
  final String? region,
  final List<GetDataSetRowLevelPermissionDataSet>? rowLevelPermissionDataSets,
  final List<GetDataSetRowLevelPermissionTagConfiguration>?
  rowLevelPermissionTagConfigurations,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'columnGroups': ?switch (columnGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDataSetColumnGroup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'columnLevelPermissionRules': ?switch (columnLevelPermissionRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSetColumnLevelPermissionRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataSetId': ?dataSetId,
      'dataSetUsageConfigurations': ?switch (dataSetUsageConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSetDataSetUsageConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fieldFolders': ?switch (fieldFolders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDataSetFieldFolder, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'importMode': ?importMode,
      'logicalTableMaps': ?switch (logicalTableMaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSetLogicalTableMap,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDataSetPermission, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'physicalTableMaps': ?switch (physicalTableMaps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSetPhysicalTableMap,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'rowLevelPermissionDataSets': ?switch (rowLevelPermissionDataSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSetRowLevelPermissionDataSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rowLevelPermissionTagConfigurations':
          ?switch (rowLevelPermissionTagConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetDataSetRowLevelPermissionTagConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptional(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      columnGroups: pulumi.decodeOptional(
        map['columnGroups'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataSetColumnGroup.fromMap),
      ),
      columnLevelPermissionRules: pulumi.decodeOptional(
        map['columnLevelPermissionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetColumnLevelPermissionRule.fromMap,
        ),
      ),
      dataSetId: pulumi.decodeOptional(map['dataSetId'], pulumi.decodeString),
      dataSetUsageConfigurations: pulumi.decodeOptional(
        map['dataSetUsageConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetDataSetUsageConfiguration.fromMap,
        ),
      ),
      fieldFolders: pulumi.decodeOptional(
        map['fieldFolders'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataSetFieldFolder.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importMode: pulumi.decodeOptional(map['importMode'], pulumi.decodeString),
      logicalTableMaps: pulumi.decodeOptional(
        map['logicalTableMaps'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataSetLogicalTableMap.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, GetDataSetPermission.fromMap),
      ),
      physicalTableMaps: pulumi.decodeOptional(
        map['physicalTableMaps'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataSetPhysicalTableMap.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rowLevelPermissionDataSets: pulumi.decodeOptional(
        map['rowLevelPermissionDataSets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetRowLevelPermissionDataSet.fromMap,
        ),
      ),
      rowLevelPermissionTagConfigurations: pulumi.decodeOptional(
        map['rowLevelPermissionTagConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetRowLevelPermissionTagConfiguration.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
