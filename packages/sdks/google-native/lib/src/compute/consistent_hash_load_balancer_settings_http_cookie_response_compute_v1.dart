// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_v1.dart';

/// The information about the HTTP Cookie on which the hash function is based for load balancing policies that use a consistent hash.
class const ConsistentHashLoadBalancerSettingsHttpCookieResponseComputeV1({
  /// Name of the cookie.
  required final pulumi.Input<String> name,

  /// Path to set for the cookie.
  required final pulumi.Input<String> path,

  /// Lifetime of the cookie.
  required final pulumi.Input<DurationResponseComputeV1> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'path': path,
      'ttl':
          pulumi.Input.mapInputValue<
            DurationResponseComputeV1,
            Map<String, dynamic>
          >(ttl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      ttl: pulumi.decodeObjectInput(
        map['ttl'],
        DurationResponseComputeV1.fromMap,
      ),
    );
  }
}
