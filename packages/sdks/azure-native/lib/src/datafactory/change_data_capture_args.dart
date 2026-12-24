// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'change_data_capture_folder.dart';
import 'mapper_policy.dart';
import 'mapper_source_connections_info.dart';
import 'mapper_target_connections_info.dart';

/// {@template pulumi_datafactory_change_data_capture_args_doc}
/// The set of arguments for ChangeDataCapture.
/// {@endtemplate}
/// {@macro pulumi_datafactory_change_data_capture_args_doc}
class const ChangeDataCaptureArgs({
  /// A boolean to determine if the vnet configuration needs to be overwritten.
  final pulumi.Input<bool?>? allowVNetOverride,

  /// The change data capture name.
  final pulumi.Input<String?>? changeDataCaptureName,

  /// The description of the change data capture.
  final pulumi.Input<String?>? description,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The folder that this CDC is in. If not specified, CDC will appear at the root level.
  final pulumi.Input<ChangeDataCaptureFolder?>? folder,

  /// CDC policy
  required final pulumi.Input<MapperPolicy> policy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// List of sources connections that can be used as sources in the CDC.
  required final pulumi.Input<List<MapperSourceConnectionsInfo>>
  sourceConnectionsInfo,

  /// Status of the CDC as to if it is running or stopped.
  final pulumi.Input<String?>? status,

  /// List of target connections that can be used as sources in the CDC.
  required final pulumi.Input<List<MapperTargetConnectionsInfo>>
  targetConnectionsInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVNetOverride': ?allowVNetOverride,
      'changeDataCaptureName': ?changeDataCaptureName,
      'description': ?description,
      'factoryName': factoryName,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            ChangeDataCaptureFolder,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'policy': pulumi.Input.mapInputValue<MapperPolicy, Map<String, dynamic>>(
        policy,
        (value) => value.toMap(),
      ),
      'resourceGroupName': resourceGroupName,
      'sourceConnectionsInfo':
          pulumi.Input.mapInputValue<
            List<MapperSourceConnectionsInfo>,
            List<Map<String, dynamic>>
          >(
            sourceConnectionsInfo,
            (value) =>
                pulumi.Input.encodeList<
                  MapperSourceConnectionsInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'targetConnectionsInfo':
          pulumi.Input.mapInputValue<
            List<MapperTargetConnectionsInfo>,
            List<Map<String, dynamic>>
          >(
            targetConnectionsInfo,
            (value) =>
                pulumi.Input.encodeList<
                  MapperTargetConnectionsInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVNetOverride: pulumi.decodeOptionalInput(
        map['allowVNetOverride'],
        pulumi.decodeBool,
      ),
      changeDataCaptureName: pulumi.decodeOptionalInput(
        map['changeDataCaptureName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        ChangeDataCaptureFolder.fromMap,
      ),
      policy: pulumi.decodeObjectInput(map['policy'], MapperPolicy.fromMap),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceConnectionsInfo: pulumi.decodeInput(
        map['sourceConnectionsInfo'],
        (value) =>
            pulumi.decodeObjectList(value, MapperSourceConnectionsInfo.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      targetConnectionsInfo: pulumi.decodeInput(
        map['targetConnectionsInfo'],
        (value) =>
            pulumi.decodeObjectList(value, MapperTargetConnectionsInfo.fromMap),
      ),
    );
  }
}
