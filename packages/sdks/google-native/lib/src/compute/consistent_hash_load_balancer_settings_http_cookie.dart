// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';

/// The information about the HTTP Cookie on which the hash function is based for load balancing policies that use a consistent hash.
class const ConsistentHashLoadBalancerSettingsHttpCookie({
  /// Name of the cookie.
  final pulumi.Input<String?>? name,

  /// Path to set for the cookie.
  final pulumi.Input<String?>? path,

  /// Lifetime of the cookie.
  final pulumi.Input<Duration?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'path': ?path,
      'ttl':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            ttl,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalObjectInput(map['ttl'], Duration.fromMap),
    );
  }
}
