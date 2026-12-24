// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_autoscaling_config.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  final List<GetInstanceAutoscalingConfig>? autoscalingConfigs,
  final String? config,
  final String? defaultBackupScheduleType,
  final String? deletionPolicy,
  final String? displayName,
  final String? edition,
  final Map<String, String>? effectiveLabels,
  final bool? forceDestroy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceType,
  final Map<String, String>? labels,
  final String? name,
  final int? numNodes,
  final int? processingUnits,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfigs': ?switch (autoscalingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceAutoscalingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'config': ?config,
      'defaultBackupScheduleType': ?defaultBackupScheduleType,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'edition': ?edition,
      'effectiveLabels': ?effectiveLabels,
      'forceDestroy': ?forceDestroy,
      'id': ?id,
      'instanceType': ?instanceType,
      'labels': ?labels,
      'name': ?name,
      'numNodes': ?numNodes,
      'processingUnits': ?processingUnits,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfigs: pulumi.decodeOptional(
        map['autoscalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAutoscalingConfig.fromMap,
        ),
      ),
      config: pulumi.decodeOptional(map['config'], pulumi.decodeString),
      defaultBackupScheduleType: pulumi.decodeOptional(
        map['defaultBackupScheduleType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      edition: pulumi.decodeOptional(map['edition'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      forceDestroy: pulumi.decodeOptional(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numNodes: pulumi.decodeOptional(map['numNodes'], pulumi.decodeInt),
      processingUnits: pulumi.decodeOptional(
        map['processingUnits'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
