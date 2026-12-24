// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The port range.
class const PortRangeResponse({
  /// The maximum port that is included in the range. It should be ranged from 1 to 65535, and be greater than or equal to portStart.
  final pulumi.Input<int?>? portEnd,

  /// The minimum port that is included in the range. It should be ranged from 1 to 65535, and be less than or equal to portEnd.
  final pulumi.Input<int?>? portStart,

  /// The network protocol of the port.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portEnd': ?portEnd,
      'portStart': ?portStart,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portEnd: pulumi.decodeOptionalInput(map['portEnd'], pulumi.decodeInt),
      portStart: pulumi.decodeOptionalInput(map['portStart'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
