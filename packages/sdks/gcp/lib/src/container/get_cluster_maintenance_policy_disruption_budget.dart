// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMaintenancePolicyDisruptionBudget({
  required final pulumi.Input<String> lastDisruptionTime,
  required final pulumi.Input<String> lastMinorVersionDisruptionTime,
  required final pulumi.Input<String> minorVersionDisruptionInterval,
  required final pulumi.Input<String> patchVersionDisruptionInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastDisruptionTime': lastDisruptionTime,
      'lastMinorVersionDisruptionTime': lastMinorVersionDisruptionTime,
      'minorVersionDisruptionInterval': minorVersionDisruptionInterval,
      'patchVersionDisruptionInterval': patchVersionDisruptionInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastDisruptionTime: pulumi.decodeInput(
        map['lastDisruptionTime'],
        pulumi.decodeString,
      ),
      lastMinorVersionDisruptionTime: pulumi.decodeInput(
        map['lastMinorVersionDisruptionTime'],
        pulumi.decodeString,
      ),
      minorVersionDisruptionInterval: pulumi.decodeInput(
        map['minorVersionDisruptionInterval'],
        pulumi.decodeString,
      ),
      patchVersionDisruptionInterval: pulumi.decodeInput(
        map['patchVersionDisruptionInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
