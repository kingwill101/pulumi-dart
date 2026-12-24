// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// High availability properties of a server
class const HighAvailabilityResponse({
  /// High availability mode for a server.
  final pulumi.Input<String?>? mode,

  /// Availability zone of the standby server.
  final pulumi.Input<String?>? standbyAvailabilityZone,

  /// The state of server high availability.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'standbyAvailabilityZone': ?standbyAvailabilityZone,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      standbyAvailabilityZone: pulumi.decodeOptionalInput(
        map['standbyAvailabilityZone'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
