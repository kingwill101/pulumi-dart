// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// High availability properties of a server
class const HighAvailability({
  /// High availability mode for a server.
  final pulumi.Input<dynamic>? mode,

  /// Availability zone of the standby server.
  final pulumi.Input<String?>? standbyAvailabilityZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'standbyAvailabilityZone': ?standbyAvailabilityZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      standbyAvailabilityZone: pulumi.decodeOptionalInput(
        map['standbyAvailabilityZone'],
        pulumi.decodeString,
      ),
    );
  }
}
