// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerMonitorGroupMember({
  /// The timestamp of when the monitor was added to the group
  final pulumi.Input<String?>? createdAt,

  /// Whether this monitor is enabled in the group
  required final pulumi.Input<bool> enabled,

  /// The ID of the Monitor to use for checking the health of origins within this pool.
  required final pulumi.Input<String> monitorId,

  /// Whether this monitor is used for monitoring only (does not affect pool health)
  required final pulumi.Input<bool> monitoringOnly,

  /// Whether this monitor must be healthy for the pool to be considered healthy
  required final pulumi.Input<bool> mustBeHealthy,

  /// The timestamp of when the monitor group member was last updated
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': enabled,
      'monitorId': monitorId,
      'monitoringOnly': monitoringOnly,
      'mustBeHealthy': mustBeHealthy,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      monitorId: pulumi.decodeInput(map['monitorId'], pulumi.decodeString),
      monitoringOnly: pulumi.decodeInput(
        map['monitoringOnly'],
        pulumi.decodeBool,
      ),
      mustBeHealthy: pulumi.decodeInput(
        map['mustBeHealthy'],
        pulumi.decodeBool,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
