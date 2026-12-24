// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_pool_auto_pause.dart';
import 'spark_pool_auto_scale.dart';
import 'spark_pool_library_requirement.dart';
import 'spark_pool_spark_config.dart';

/// {@template pulumi_synapse_spark_pool_spark_pool_args_doc}
/// The set of arguments for SparkPool.
/// {@endtemplate}
/// {@macro pulumi_synapse_spark_pool_spark_pool_args_doc}
class const SparkPoolArgs({
  /// An `autoPause` block as defined below.
  final pulumi.Input<SparkPoolAutoPause?>? autoPause,

  /// An `autoScale` block as defined below. Exactly one of `nodeCount` or `autoScale` must be specified.
  final pulumi.Input<SparkPoolAutoScale?>? autoScale,

  /// The cache size in the Spark Pool.
  final pulumi.Input<int?>? cacheSize,

  /// Indicates whether compute isolation is enabled or not. Defaults to `false`.
  final pulumi.Input<bool?>? computeIsolationEnabled,
  final pulumi.Input<bool?>? dynamicExecutorAllocationEnabled,
  final pulumi.Input<SparkPoolLibraryRequirement?>? libraryRequirement,
  final pulumi.Input<int?>? maxExecutors,
  final pulumi.Input<int?>? minExecutors,

  /// The name which should be used for this Synapse Spark Pool. Changing this forces a new Synapse Spark Pool to be created.
  final pulumi.Input<String?>? name,

  /// The number of nodes in the Spark Pool. Exactly one of `nodeCount` or `autoScale` must be specified.
  final pulumi.Input<int?>? nodeCount,

  /// The level of node in the Spark Pool. Possible values are `Small`, `Medium`, `Large`, `None`, `XLarge`, `XXLarge` and `XXXLarge`.
  required final pulumi.Input<String> nodeSize,

  /// The kind of nodes that the Spark Pool provides. Possible values are `HardwareAcceleratedFPGA`, `HardwareAcceleratedGPU`, `MemoryOptimized`, and `None`.
  required final pulumi.Input<String> nodeSizeFamily,
  final pulumi.Input<bool?>? sessionLevelPackagesEnabled,
  final pulumi.Input<SparkPoolSparkConfig?>? sparkConfig,
  final pulumi.Input<String?>? sparkEventsFolder,
  final pulumi.Input<String?>? sparkLogFolder,

  /// The Apache Spark version. Possible values are `3.4` and `3.5`.
  required final pulumi.Input<String> sparkVersion,

  /// The ID of the Synapse Workspace where the Synapse Spark Pool should exist. Changing this forces a new Synapse Spark Pool to be created.
  required final pulumi.Input<String> synapseWorkspaceId,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPause':
          ?pulumi.Input.mapOptionalInputValue<
            SparkPoolAutoPause,
            Map<String, dynamic>
          >(autoPause, (value) => value.toMap()),
      'autoScale':
          ?pulumi.Input.mapOptionalInputValue<
            SparkPoolAutoScale,
            Map<String, dynamic>
          >(autoScale, (value) => value.toMap()),
      'cacheSize': ?cacheSize,
      'computeIsolationEnabled': ?computeIsolationEnabled,
      'dynamicExecutorAllocationEnabled': ?dynamicExecutorAllocationEnabled,
      'libraryRequirement':
          ?pulumi.Input.mapOptionalInputValue<
            SparkPoolLibraryRequirement,
            Map<String, dynamic>
          >(libraryRequirement, (value) => value.toMap()),
      'maxExecutors': ?maxExecutors,
      'minExecutors': ?minExecutors,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nodeSize': nodeSize,
      'nodeSizeFamily': nodeSizeFamily,
      'sessionLevelPackagesEnabled': ?sessionLevelPackagesEnabled,
      'sparkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SparkPoolSparkConfig,
            Map<String, dynamic>
          >(sparkConfig, (value) => value.toMap()),
      'sparkEventsFolder': ?sparkEventsFolder,
      'sparkLogFolder': ?sparkLogFolder,
      'sparkVersion': sparkVersion,
      'synapseWorkspaceId': synapseWorkspaceId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPause: pulumi.decodeOptionalObjectInput(
        map['autoPause'],
        SparkPoolAutoPause.fromMap,
      ),
      autoScale: pulumi.decodeOptionalObjectInput(
        map['autoScale'],
        SparkPoolAutoScale.fromMap,
      ),
      cacheSize: pulumi.decodeOptionalInput(map['cacheSize'], pulumi.decodeInt),
      computeIsolationEnabled: pulumi.decodeOptionalInput(
        map['computeIsolationEnabled'],
        pulumi.decodeBool,
      ),
      dynamicExecutorAllocationEnabled: pulumi.decodeOptionalInput(
        map['dynamicExecutorAllocationEnabled'],
        pulumi.decodeBool,
      ),
      libraryRequirement: pulumi.decodeOptionalObjectInput(
        map['libraryRequirement'],
        SparkPoolLibraryRequirement.fromMap,
      ),
      maxExecutors: pulumi.decodeOptionalInput(
        map['maxExecutors'],
        pulumi.decodeInt,
      ),
      minExecutors: pulumi.decodeOptionalInput(
        map['minExecutors'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeSize: pulumi.decodeInput(map['nodeSize'], pulumi.decodeString),
      nodeSizeFamily: pulumi.decodeInput(
        map['nodeSizeFamily'],
        pulumi.decodeString,
      ),
      sessionLevelPackagesEnabled: pulumi.decodeOptionalInput(
        map['sessionLevelPackagesEnabled'],
        pulumi.decodeBool,
      ),
      sparkConfig: pulumi.decodeOptionalObjectInput(
        map['sparkConfig'],
        SparkPoolSparkConfig.fromMap,
      ),
      sparkEventsFolder: pulumi.decodeOptionalInput(
        map['sparkEventsFolder'],
        pulumi.decodeString,
      ),
      sparkLogFolder: pulumi.decodeOptionalInput(
        map['sparkLogFolder'],
        pulumi.decodeString,
      ),
      sparkVersion: pulumi.decodeInput(
        map['sparkVersion'],
        pulumi.decodeString,
      ),
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
