// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkersRoute.
class const GetWorkersRouteResult({
  /// Identifier.
  final String? id,

  /// Pattern to match incoming requests against. [Learn more](https://developers.cloudflare.com/workers/configuration/routing/routes/#matching-behavior).
  final String? pattern,

  /// Identifier.
  final String? routeId,

  /// Name of the script to run if the route matches.
  final String? script,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'pattern': ?pattern,
      'routeId': ?routeId,
      'script': ?script,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      pattern: pulumi.decodeOptional(map['pattern'], pulumi.decodeString),
      routeId: pulumi.decodeOptional(map['routeId'], pulumi.decodeString),
      script: pulumi.decodeOptional(map['script'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
