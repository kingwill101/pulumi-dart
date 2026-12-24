// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleRouteMethods({
  /// The non-empty set of HTTP methods that are allowed for this route.
  /// Any combination of "GET", "HEAD", "OPTIONS", "PUT", "POST", "DELETE", and "PATCH".
  final pulumi.Input<List<String>?>? allowedMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedMethods': ?allowedMethods};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMethods: pulumi.decodeOptionalInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
