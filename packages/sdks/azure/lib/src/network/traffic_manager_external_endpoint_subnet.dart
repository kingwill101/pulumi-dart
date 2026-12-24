// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrafficManagerExternalEndpointSubnet({
  /// The first IP Address in this subnet.
  required final pulumi.Input<String> first,

  /// The last IP Address in this subnet.
  final pulumi.Input<String?>? last,

  /// The block size (number of leading bits in the subnet mask).
  final pulumi.Input<int?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'first': first, 'last': ?last, 'scope': ?scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      first: pulumi.decodeInput(map['first'], pulumi.decodeString),
      last: pulumi.decodeOptionalInput(map['last'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeInt),
    );
  }
}
