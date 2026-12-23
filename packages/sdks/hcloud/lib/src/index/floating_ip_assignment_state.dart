// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FloatingIpAssignment resources.
class FloatingIpAssignmentState {
  /// ID of the Floating IP.
  final pulumi.Input<int?>? floatingIpId;
  /// ID of the Server the Floating IP is assigned to.
  final pulumi.Input<int?>? serverId;

  /// Creates a new [FloatingIpAssignmentState].
  /// [floatingIpId] ID of the Floating IP.
  /// [serverId] ID of the Server the Floating IP is assigned to.
  const FloatingIpAssignmentState({
    this.floatingIpId,
    this.serverId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'floatingIpId': ?floatingIpId,
      'serverId': ?serverId,
    };
  }

  factory FloatingIpAssignmentState.fromMap(Map<String, dynamic> map) {
    return FloatingIpAssignmentState(
      floatingIpId: (() { final guardedValue = map['floatingIpId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      serverId: (() { final guardedValue = map['serverId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
