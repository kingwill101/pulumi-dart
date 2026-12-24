// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_component.dart';

/// Defines the Arc Agent properties for the clusters.
class ArcAgentProfile {
  /// Indicates whether the Arc agents on the be upgraded automatically to the latest version. Defaults to Enabled.
  final pulumi.Input<dynamic>? agentAutoUpgrade;

  /// Version of the Arc agents to be installed on the cluster resource
  final pulumi.Input<String?>? desiredAgentVersion;

  /// List of system extensions can be installed on the cluster resource.
  final pulumi.Input<List<SystemComponent>?>? systemComponents;

  /// Creates a new [ArcAgentProfile].
  /// [agentAutoUpgrade] Indicates whether the Arc agents on the be upgraded automatically to the latest version. Defaults to Enabled.
  /// [desiredAgentVersion] Version of the Arc agents to be installed on the cluster resource
  /// [systemComponents] List of system extensions can be installed on the cluster resource.
  new({
    pulumi.Input<dynamic>? agentAutoUpgrade,
    this.desiredAgentVersion,
    this.systemComponents,
  }) : agentAutoUpgrade = agentAutoUpgrade ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAutoUpgrade': ?agentAutoUpgrade,
      'desiredAgentVersion': ?desiredAgentVersion,
      'systemComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemComponent>,
            List<Map<String, dynamic>>
          >(
            systemComponents,
            (value) =>
                pulumi.Input.encodeList<SystemComponent, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAutoUpgrade: pulumi.decodeOptionalInput(
        map['agentAutoUpgrade'],
        (value) => value,
      ),
      desiredAgentVersion: pulumi.decodeOptionalInput(
        map['desiredAgentVersion'],
        pulumi.decodeString,
      ),
      systemComponents: pulumi.decodeOptionalInput(
        map['systemComponents'],
        (value) => pulumi.decodeObjectList(value, SystemComponent.fromMap),
      ),
    );
  }
}
