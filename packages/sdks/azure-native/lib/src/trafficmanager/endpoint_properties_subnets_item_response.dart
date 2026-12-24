// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subnet first address, scope, and/or last address.
class const EndpointPropertiesSubnetsItemResponse({
  /// First address in the subnet.
  final pulumi.Input<String?>? first,

  /// Last address in the subnet.
  final pulumi.Input<String?>? last,

  /// Block size (number of leading bits in the subnet mask).
  final pulumi.Input<int?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'first': ?first, 'last': ?last, 'scope': ?scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      first: pulumi.decodeOptionalInput(map['first'], pulumi.decodeString),
      last: pulumi.decodeOptionalInput(map['last'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeInt),
    );
  }
}
