// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_column_group.dart';
import 'data_set_column_level_permission_rule.dart';
import 'data_set_data_set_usage_configuration.dart';
import 'data_set_field_folder.dart';
import 'data_set_logical_table_map.dart';
import 'data_set_output_column.dart';
import 'data_set_permission.dart';
import 'data_set_physical_table_map.dart';
import 'data_set_refresh_properties.dart';
import 'data_set_row_level_permission_data_set.dart';
import 'data_set_row_level_permission_tag_configuration.dart';

/// Input properties used for looking up and filtering DataSet resources.
class const DataSetState({
  /// ARN of the data set.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Groupings of columns that work together in certain Amazon QuickSight features. Currently, only geospatial hierarchy is supported. See `columnGroups` Block below.
  final pulumi.Input<List<DataSetColumnGroup>?>? columnGroups,

  /// Set of 1 or more definitions of a [ColumnLevelPermissionRule](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_ColumnLevelPermissionRule.html). See `columnLevelPermissionRules` Block below.
  final pulumi.Input<List<DataSetColumnLevelPermissionRule>?>?
  columnLevelPermissionRules,

  /// Identifier for the data set.
  final pulumi.Input<String?>? dataSetId,

  /// Usage configuration to apply to child datasets that reference this dataset as a source. See `dataSetUsageConfiguration` Block below.
  final pulumi.Input<DataSetDataSetUsageConfiguration?>?
  dataSetUsageConfiguration,

  /// Folder that contains fields and nested subfolders for your dataset. See `fieldFolders` Block below.
  final pulumi.Input<List<DataSetFieldFolder>?>? fieldFolders,

  /// Whether to import the data into SPICE. Valid values are `SPICE` and `DIRECT_QUERY`.
  final pulumi.Input<String?>? importMode,

  /// Configures the combination and transformation of the data from the physical tables. Maximum of 1 entry. See `logicalTableMap` Block below.
  final pulumi.Input<List<DataSetLogicalTableMap>?>? logicalTableMaps,

  /// Display name for the dataset.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Final set of columns available for use in analyses and dashboards after all data preparation and transformation steps have been applied within the data set. See `outputColumns` Block below.
  final pulumi.Input<List<DataSetOutputColumn>?>? outputColumns,

  /// Set of resource permissions on the data source. Maximum of 64 items. See `permissions` Block below.
  final pulumi.Input<List<DataSetPermission>?>? permissions,

  /// Declares the physical tables that are available in the underlying data sources. See `physicalTableMap` Block below.
  final pulumi.Input<List<DataSetPhysicalTableMap>?>? physicalTableMaps,

  /// Refresh properties for the data set. **NOTE**: Only valid when `importMode` is set to `SPICE`. See `refreshProperties` Block below.
  final pulumi.Input<DataSetRefreshProperties?>? refreshProperties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Row-level security configuration for the data that you want to create. See `rowLevelPermissionDataSet` Block below.
  final pulumi.Input<DataSetRowLevelPermissionDataSet?>?
  rowLevelPermissionDataSet,

  /// Configuration of tags on a dataset to set row-level security. Row-level security tags are currently supported for anonymous embedding only. See `rowLevelPermissionTagConfiguration` Block below.
  final pulumi.Input<DataSetRowLevelPermissionTagConfiguration?>?
  rowLevelPermissionTagConfiguration,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Purpose of the data set. The only valid value is `RLS_RULES`, which designates this data set as a Row Level Security (RLS) rules dataset. An RLS rules dataset is used to control access to data at the row level in QuickSight analyses and dashboards. See the [AWS documentation](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_CreateDataSet.html#API_CreateDataSet_RequestSyntax) for details.
  final pulumi.Input<String?>? useAs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'columnGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetColumnGroup>,
            List<Map<String, dynamic>>
          >(
            columnGroups,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetColumnGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columnLevelPermissionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetColumnLevelPermissionRule>,
            List<Map<String, dynamic>>
          >(
            columnLevelPermissionRules,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetColumnLevelPermissionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSetId': ?dataSetId,
      'dataSetUsageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetDataSetUsageConfiguration,
            Map<String, dynamic>
          >(dataSetUsageConfiguration, (value) => value.toMap()),
      'fieldFolders':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetFieldFolder>,
            List<Map<String, dynamic>>
          >(
            fieldFolders,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetFieldFolder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'importMode': ?importMode,
      'logicalTableMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetLogicalTableMap>,
            List<Map<String, dynamic>>
          >(
            logicalTableMaps,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetLogicalTableMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'outputColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetOutputColumn>,
            List<Map<String, dynamic>>
          >(
            outputColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetOutputColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'physicalTableMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetPhysicalTableMap>,
            List<Map<String, dynamic>>
          >(
            physicalTableMaps,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetPhysicalTableMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'refreshProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetRefreshProperties,
            Map<String, dynamic>
          >(refreshProperties, (value) => value.toMap()),
      'region': ?region,
      'rowLevelPermissionDataSet':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetRowLevelPermissionDataSet,
            Map<String, dynamic>
          >(rowLevelPermissionDataSet, (value) => value.toMap()),
      'rowLevelPermissionTagConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetRowLevelPermissionTagConfiguration,
            Map<String, dynamic>
          >(rowLevelPermissionTagConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'useAs': ?useAs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      columnGroups: pulumi.decodeOptionalInput(
        map['columnGroups'],
        (value) => pulumi.decodeObjectList(value, DataSetColumnGroup.fromMap),
      ),
      columnLevelPermissionRules: pulumi.decodeOptionalInput(
        map['columnLevelPermissionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSetColumnLevelPermissionRule.fromMap,
        ),
      ),
      dataSetId: pulumi.decodeOptionalInput(
        map['dataSetId'],
        pulumi.decodeString,
      ),
      dataSetUsageConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataSetUsageConfiguration'],
        DataSetDataSetUsageConfiguration.fromMap,
      ),
      fieldFolders: pulumi.decodeOptionalInput(
        map['fieldFolders'],
        (value) => pulumi.decodeObjectList(value, DataSetFieldFolder.fromMap),
      ),
      importMode: pulumi.decodeOptionalInput(
        map['importMode'],
        pulumi.decodeString,
      ),
      logicalTableMaps: pulumi.decodeOptionalInput(
        map['logicalTableMaps'],
        (value) =>
            pulumi.decodeObjectList(value, DataSetLogicalTableMap.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputColumns: pulumi.decodeOptionalInput(
        map['outputColumns'],
        (value) => pulumi.decodeObjectList(value, DataSetOutputColumn.fromMap),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, DataSetPermission.fromMap),
      ),
      physicalTableMaps: pulumi.decodeOptionalInput(
        map['physicalTableMaps'],
        (value) =>
            pulumi.decodeObjectList(value, DataSetPhysicalTableMap.fromMap),
      ),
      refreshProperties: pulumi.decodeOptionalObjectInput(
        map['refreshProperties'],
        DataSetRefreshProperties.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rowLevelPermissionDataSet: pulumi.decodeOptionalObjectInput(
        map['rowLevelPermissionDataSet'],
        DataSetRowLevelPermissionDataSet.fromMap,
      ),
      rowLevelPermissionTagConfiguration: pulumi.decodeOptionalObjectInput(
        map['rowLevelPermissionTagConfiguration'],
        DataSetRowLevelPermissionTagConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useAs: pulumi.decodeOptionalInput(map['useAs'], pulumi.decodeString),
    );
  }
}
