// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteMapRuleMatchCriterion({
  /// A list of AS paths which this criterion matches.
  final pulumi.Input<List<String>?>? asPaths,

  /// A list of BGP communities which this criterion matches.
  final pulumi.Input<List<String>?>? communities,

  /// The match condition to apply the rule of the Route Map. Possible values are `Contains`, `Equals`, `NotContains`, `NotEquals` and `Unknown`.
  required final pulumi.Input<String> matchCondition,

  /// A list of route prefixes which this criterion matches.
  final pulumi.Input<List<String>?>? routePrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPaths': ?asPaths,
      'communities': ?communities,
      'matchCondition': matchCondition,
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
      matchCondition: pulumi.decodeInput(
        map['matchCondition'],
        pulumi.decodeString,
      ),
      routePrefixes: pulumi.decodeOptionalInput(
        map['routePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
