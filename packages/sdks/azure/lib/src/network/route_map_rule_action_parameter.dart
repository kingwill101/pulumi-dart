// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteMapRuleActionParameter({
  /// A list of AS paths.
  final pulumi.Input<List<String>?>? asPaths,

  /// A list of BGP communities.
  final pulumi.Input<List<String>?>? communities,

  /// A list of route prefixes.
  final pulumi.Input<List<String>?>? routePrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPaths': ?asPaths,
      'communities': ?communities,
      'routePrefixes': ?routePrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asPaths: pulumi.decodeOptionalInput(
        map['asPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      communities: pulumi.decodeOptionalInput(
        map['communities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routePrefixes: pulumi.decodeOptionalInput(
        map['routePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
