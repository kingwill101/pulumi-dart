// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A matching criteria which matches routes based on route prefix, community, and AS path.
class const CriterionResponse({
  /// List of AS paths which this criteria matches.
  final pulumi.Input<List<String>?>? asPath,

  /// List of BGP communities which this criteria matches.
  final pulumi.Input<List<String>?>? community,

  /// Match condition to apply RouteMap rules.
  final pulumi.Input<String?>? matchCondition,

  /// List of route prefixes which this criteria matches.
  final pulumi.Input<List<String>?>? routePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPath': ?asPath,
      'community': ?community,
      'matchCondition': ?matchCondition,
      'routePrefix': ?routePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asPath: pulumi.decodeOptionalInput(
        map['asPath'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      community: pulumi.decodeOptionalInput(
        map['community'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchCondition: pulumi.decodeOptionalInput(
        map['matchCondition'],
        pulumi.decodeString,
      ),
      routePrefix: pulumi.decodeOptionalInput(
        map['routePrefix'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
