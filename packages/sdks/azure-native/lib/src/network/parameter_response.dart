// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for an Action.
class const ParameterResponse({
  /// List of AS paths.
  final pulumi.Input<List<String>?>? asPath,

  /// List of BGP communities.
  final pulumi.Input<List<String>?>? community,

  /// List of route prefixes.
  final pulumi.Input<List<String>?>? routePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPath': ?asPath,
      'community': ?community,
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
      routePrefix: pulumi.decodeOptionalInput(
        map['routePrefix'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
