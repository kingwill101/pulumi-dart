// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_pause_properties_response.dart';
import 'auto_scale_properties_response.dart';
import 'dynamic_executor_allocation_response.dart';
import 'library_info_response.dart';
import 'library_requirements_response.dart';
import 'spark_config_properties_response.dart';

/// Result data returned by getBigDataPool.
class const GetBigDataPoolResult({
  /// Auto-pausing properties
  final AutoPausePropertiesResponse? autoPause,

  /// Auto-scaling properties
  final AutoScalePropertiesResponse? autoScale,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The cache size
  final int? cacheSize,

  /// The time when the Big Data pool was created.
  final String? creationDate,

  /// List of custom libraries/packages associated with the spark pool.
  final List<LibraryInfoResponse>? customLibraries,

  /// The default folder where Spark logs will be written.
  final String? defaultSparkLogFolder,

  /// Dynamic Executor Allocation
  final DynamicExecutorAllocationResponse? dynamicExecutorAllocation,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Whether autotune is required or not.
  final bool? isAutotuneEnabled,

  /// Whether compute isolation is required or not.
  final bool? isComputeIsolationEnabled,

  /// The time when the Big Data pool was updated successfully.
  final String? lastSucceededTimestamp,

  /// Library version requirements
  final LibraryRequirementsResponse? libraryRequirements,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The number of nodes in the Big Data pool.
  final int? nodeCount,

  /// The level of compute power that each node in the Big Data pool has.
  final String? nodeSize,

  /// The kind of nodes that the Big Data pool provides.
  final String? nodeSizeFamily,

  /// The state of the Big Data pool.
  final String? provisioningState,

  /// Whether session level packages enabled.
  final bool? sessionLevelPackagesEnabled,

  /// Spark configuration file to specify additional properties
  final SparkConfigPropertiesResponse? sparkConfigProperties,

  /// The Spark events folder
  final String? sparkEventsFolder,

  /// The Apache Spark version.
  final String? sparkVersion,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPause': ?autoPause?.toMap(),
      'autoScale': ?autoScale?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'cacheSize': ?cacheSize,
      'creationDate': ?creationDate,
      'customLibraries': ?switch (customLibraries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<LibraryInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'defaultSparkLogFolder': ?defaultSparkLogFolder,
      'dynamicExecutorAllocation': ?dynamicExecutorAllocation?.toMap(),
      'id': ?id,
      'isAutotuneEnabled': ?isAutotuneEnabled,
      'isComputeIsolationEnabled': ?isComputeIsolationEnabled,
      'lastSucceededTimestamp': ?lastSucceededTimestamp,
      'libraryRequirements': ?libraryRequirements?.toMap(),
      'location': ?location,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nodeSize': ?nodeSize,
      'nodeSizeFamily': ?nodeSizeFamily,
      'provisioningState': ?provisioningState,
      'sessionLevelPackagesEnabled': ?sessionLevelPackagesEnabled,
      'sparkConfigProperties': ?sparkConfigProperties?.toMap(),
      'sparkEventsFolder': ?sparkEventsFolder,
      'sparkVersion': ?sparkVersion,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPause: pulumi.decodeNullableObject(
        map['autoPause'],
        AutoPausePropertiesResponse.fromMap,
      ),
      autoScale: pulumi.decodeNullableObject(
        map['autoScale'],
        AutoScalePropertiesResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cacheSize: pulumi.decodeOptional(map['cacheSize'], pulumi.decodeInt),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      customLibraries: pulumi.decodeOptional(
        map['customLibraries'],
        (value) => pulumi.decodeObjectList(value, LibraryInfoResponse.fromMap),
      ),
      defaultSparkLogFolder: pulumi.decodeOptional(
        map['defaultSparkLogFolder'],
        pulumi.decodeString,
      ),
      dynamicExecutorAllocation: pulumi.decodeNullableObject(
        map['dynamicExecutorAllocation'],
        DynamicExecutorAllocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAutotuneEnabled: pulumi.decodeOptional(
        map['isAutotuneEnabled'],
        pulumi.decodeBool,
      ),
      isComputeIsolationEnabled: pulumi.decodeOptional(
        map['isComputeIsolationEnabled'],
        pulumi.decodeBool,
      ),
      lastSucceededTimestamp: pulumi.decodeOptional(
        map['lastSucceededTimestamp'],
        pulumi.decodeString,
      ),
      libraryRequirements: pulumi.decodeNullableObject(
        map['libraryRequirements'],
        LibraryRequirementsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      nodeSize: pulumi.decodeOptional(map['nodeSize'], pulumi.decodeString),
      nodeSizeFamily: pulumi.decodeOptional(
        map['nodeSizeFamily'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sessionLevelPackagesEnabled: pulumi.decodeOptional(
        map['sessionLevelPackagesEnabled'],
        pulumi.decodeBool,
      ),
      sparkConfigProperties: pulumi.decodeNullableObject(
        map['sparkConfigProperties'],
        SparkConfigPropertiesResponse.fromMap,
      ),
      sparkEventsFolder: pulumi.decodeOptional(
        map['sparkEventsFolder'],
        pulumi.decodeString,
      ),
      sparkVersion: pulumi.decodeOptional(
        map['sparkVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
