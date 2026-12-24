// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WireGroupWireGroupProperties({
  /// Type of wire group (enum).
  /// WIRE: a single pseudowire over two Interconnect connections   with no redundancy.
  /// REDUNDANT: two pseudowires over four Interconnect connections, with two connections in one metro and two connections in another metro.
  /// BOX_AND_CROSS: four pseudowires over four Interconnect connections, with two connections in one metro and two connections in another metro.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
