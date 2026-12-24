// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMaintenancePolicyDisruptionBudget({
  /// The last disruption time of the control plane.
  ///
  /// Examples:
  final pulumi.Input<String?>? lastDisruptionTime,

  /// The last minor version disruption time of the control plane.
  final pulumi.Input<String?>? lastMinorVersionDisruptionTime,

  /// The minimum duration between two minor version upgrades of the control plane.
  final pulumi.Input<String?>? minorVersionDisruptionInterval,

  /// The minimum duration between two patch version upgrades of the control plane.
  final pulumi.Input<String?>? patchVersionDisruptionInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastDisruptionTime': ?lastDisruptionTime,
      'lastMinorVersionDisruptionTime': ?lastMinorVersionDisruptionTime,
      'minorVersionDisruptionInterval': ?minorVersionDisruptionInterval,
      'patchVersionDisruptionInterval': ?patchVersionDisruptionInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastDisruptionTime: pulumi.decodeOptionalInput(
        map['lastDisruptionTime'],
        pulumi.decodeString,
      ),
      lastMinorVersionDisruptionTime: pulumi.decodeOptionalInput(
        map['lastMinorVersionDisruptionTime'],
        pulumi.decodeString,
      ),
      minorVersionDisruptionInterval: pulumi.decodeOptionalInput(
        map['minorVersionDisruptionInterval'],
        pulumi.decodeString,
      ),
      patchVersionDisruptionInterval: pulumi.decodeOptionalInput(
        map['patchVersionDisruptionInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
