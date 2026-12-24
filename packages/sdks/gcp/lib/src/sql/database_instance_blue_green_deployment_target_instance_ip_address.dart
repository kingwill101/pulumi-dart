// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceBlueGreenDeploymentTargetInstanceIpAddress({
  /// The IPv4 address assigned to the target instance.
  final pulumi.Input<String?>? ipAddress,

  /// The time this IP address will be retired, in RFC 3339 format.
  final pulumi.Input<String?>? timeToRetire,

  /// The type of this IP address (`PRIMARY`, `OUTGOING`, or `PRIVATE`).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'timeToRetire': ?timeToRetire,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      timeToRetire: pulumi.decodeOptionalInput(
        map['timeToRetire'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
