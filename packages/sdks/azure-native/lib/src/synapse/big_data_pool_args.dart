// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_pause_properties.dart';
import 'auto_scale_properties.dart';
import 'dynamic_executor_allocation.dart';
import 'library_info.dart';
import 'library_requirements.dart';
import 'spark_config_properties.dart';

/// {@template pulumi_synapse_big_data_pool_args_doc}
/// The set of arguments for BigDataPool.
/// {@endtemplate}
/// {@macro pulumi_synapse_big_data_pool_args_doc}
class const BigDataPoolArgs({
  /// Auto-pausing properties
  final pulumi.Input<AutoPauseProperties?>? autoPause,

  /// Auto-scaling properties
  final pulumi.Input<AutoScaleProperties?>? autoScale,

  /// Big Data pool name
  final pulumi.Input<String?>? bigDataPoolName,

  /// The cache size
  final pulumi.Input<int?>? cacheSize,

  /// List of custom libraries/packages associated with the spark pool.
  final pulumi.Input<List<LibraryInfo>?>? customLibraries,

  /// The default folder where Spark logs will be written.
  final pulumi.Input<String?>? defaultSparkLogFolder,

  /// Dynamic Executor Allocation
  final pulumi.Input<DynamicExecutorAllocation?>? dynamicExecutorAllocation,

  /// Whether to stop any running jobs in the Big Data pool
  final pulumi.Input<bool?>? force,

  /// Whether autotune is required or not.
  final pulumi.Input<bool?>? isAutotuneEnabled,

  /// Whether compute isolation is required or not.
  final pulumi.Input<bool?>? isComputeIsolationEnabled,

  /// Library version requirements
  final pulumi.Input<LibraryRequirements?>? libraryRequirements,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The number of nodes in the Big Data pool.
  final pulumi.Input<int?>? nodeCount,

  /// The level of compute power that each node in the Big Data pool has.
  final pulumi.Input<dynamic>? nodeSize,

  /// The kind of nodes that the Big Data pool provides.
  final pulumi.Input<dynamic>? nodeSizeFamily,

  /// The state of the Big Data pool.
  final pulumi.Input<String?>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Whether session level packages enabled.
  final pulumi.Input<bool?>? sessionLevelPackagesEnabled,

  /// Spark configuration file to specify additional properties
  final pulumi.Input<SparkConfigProperties?>? sparkConfigProperties,

  /// The Spark events folder
  final pulumi.Input<String?>? sparkEventsFolder,

  /// The Apache Spark version.
  final pulumi.Input<String?>? sparkVersion,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPause':
          ?pulumi.Input.mapOptionalInputValue<
            AutoPauseProperties,
            Map<String, dynamic>
          >(autoPause, (value) => value.toMap()),
      'autoScale':
          ?pulumi.Input.mapOptionalInputValue<
            AutoScaleProperties,
            Map<String, dynamic>
          >(autoScale, (value) => value.toMap()),
      'bigDataPoolName': ?bigDataPoolName,
      'cacheSize': ?cacheSize,
      'customLibraries':
          ?pulumi.Input.mapOptionalInputValue<
            List<LibraryInfo>,
            List<Map<String, dynamic>>
          >(
            customLibraries,
            (value) =>
                pulumi.Input.encodeList<LibraryInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultSparkLogFolder': ?defaultSparkLogFolder,
      'dynamicExecutorAllocation':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicExecutorAllocation,
            Map<String, dynamic>
          >(dynamicExecutorAllocation, (value) => value.toMap()),
      'force': ?force,
      'isAutotuneEnabled': ?isAutotuneEnabled,
      'isComputeIsolationEnabled': ?isComputeIsolationEnabled,
      'libraryRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            LibraryRequirements,
            Map<String, dynamic>
          >(libraryRequirements, (value) => value.toMap()),
      'location': ?location,
      'nodeCount': ?nodeCount,
      'nodeSize': ?nodeSize,
      'nodeSizeFamily': ?nodeSizeFamily,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'sessionLevelPackagesEnabled': ?sessionLevelPackagesEnabled,
      'sparkConfigProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SparkConfigProperties,
            Map<String, dynamic>
          >(sparkConfigProperties, (value) => value.toMap()),
      'sparkEventsFolder': ?sparkEventsFolder,
      'sparkVersion': ?sparkVersion,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPause: pulumi.decodeOptionalObjectInput(
        map['autoPause'],
        AutoPauseProperties.fromMap,
      ),
      autoScale: pulumi.decodeOptionalObjectInput(
        map['autoScale'],
        AutoScaleProperties.fromMap,
      ),
      bigDataPoolName: pulumi.decodeOptionalInput(
        map['bigDataPoolName'],
        pulumi.decodeString,
      ),
      cacheSize: pulumi.decodeOptionalInput(map['cacheSize'], pulumi.decodeInt),
      customLibraries: pulumi.decodeOptionalInput(
        map['customLibraries'],
        (value) => pulumi.decodeObjectList(value, LibraryInfo.fromMap),
      ),
      defaultSparkLogFolder: pulumi.decodeOptionalInput(
        map['defaultSparkLogFolder'],
        pulumi.decodeString,
      ),
      dynamicExecutorAllocation: pulumi.decodeOptionalObjectInput(
        map['dynamicExecutorAllocation'],
        DynamicExecutorAllocation.fromMap,
      ),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      isAutotuneEnabled: pulumi.decodeOptionalInput(
        map['isAutotuneEnabled'],
        pulumi.decodeBool,
      ),
      isComputeIsolationEnabled: pulumi.decodeOptionalInput(
        map['isComputeIsolationEnabled'],
        pulumi.decodeBool,
      ),
      libraryRequirements: pulumi.decodeOptionalObjectInput(
        map['libraryRequirements'],
        LibraryRequirements.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeSize: pulumi.decodeOptionalInput(map['nodeSize'], (value) => value),
      nodeSizeFamily: pulumi.decodeOptionalInput(
        map['nodeSizeFamily'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sessionLevelPackagesEnabled: pulumi.decodeOptionalInput(
        map['sessionLevelPackagesEnabled'],
        pulumi.decodeBool,
      ),
      sparkConfigProperties: pulumi.decodeOptionalObjectInput(
        map['sparkConfigProperties'],
        SparkConfigProperties.fromMap,
      ),
      sparkEventsFolder: pulumi.decodeOptionalInput(
        map['sparkEventsFolder'],
        pulumi.decodeString,
      ),
      sparkVersion: pulumi.decodeOptionalInput(
        map['sparkVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
