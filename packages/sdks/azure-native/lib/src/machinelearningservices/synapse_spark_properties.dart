// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_pause_properties.dart';
import 'auto_scale_properties.dart';

class const SynapseSparkProperties({
  /// Auto pause properties.
  final pulumi.Input<AutoPauseProperties?>? autoPauseProperties,

  /// Auto scale properties.
  final pulumi.Input<AutoScaleProperties?>? autoScaleProperties,

  /// The number of compute nodes currently assigned to the compute.
  final pulumi.Input<int?>? nodeCount,

  /// Node size.
  final pulumi.Input<String?>? nodeSize,

  /// Node size family.
  final pulumi.Input<String?>? nodeSizeFamily,

  /// Pool name.
  final pulumi.Input<String?>? poolName,

  /// Name of the resource group in which workspace is located.
  final pulumi.Input<String?>? resourceGroup,

  /// Spark version.
  final pulumi.Input<String?>? sparkVersion,

  /// Azure subscription identifier.
  final pulumi.Input<String?>? subscriptionId,

  /// Name of Azure Machine Learning workspace.
  final pulumi.Input<String?>? workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPauseProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutoPauseProperties,
            Map<String, dynamic>
          >(autoPauseProperties, (value) => value.toMap()),
      'autoScaleProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutoScaleProperties,
            Map<String, dynamic>
          >(autoScaleProperties, (value) => value.toMap()),
      'nodeCount': ?nodeCount,
      'nodeSize': ?nodeSize,
      'nodeSizeFamily': ?nodeSizeFamily,
      'poolName': ?poolName,
      'resourceGroup': ?resourceGroup,
      'sparkVersion': ?sparkVersion,
      'subscriptionId': ?subscriptionId,
      'workspaceName': ?workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPauseProperties: pulumi.decodeOptionalObjectInput(
        map['autoPauseProperties'],
        AutoPauseProperties.fromMap,
      ),
      autoScaleProperties: pulumi.decodeOptionalObjectInput(
        map['autoScaleProperties'],
        AutoScaleProperties.fromMap,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nodeSize: pulumi.decodeOptionalInput(
        map['nodeSize'],
        pulumi.decodeString,
      ),
      nodeSizeFamily: pulumi.decodeOptionalInput(
        map['nodeSizeFamily'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      sparkVersion: pulumi.decodeOptionalInput(
        map['sparkVersion'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeOptionalInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
