// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Route Properties.
class const StaticRoutePropertiesResponse({
  /// List of next hop addresses.
  required final pulumi.Input<List<String>> nextHop,

  /// Prefix of the route.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextHop': nextHop, 'prefix': prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextHop: pulumi.decodeInput(
        map['nextHop'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
