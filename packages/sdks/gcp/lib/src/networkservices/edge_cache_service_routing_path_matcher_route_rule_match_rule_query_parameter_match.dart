// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleQueryParameterMatch({
  /// The queryParameterMatch matches if the value of the parameter exactly matches the contents of exactMatch.
  final pulumi.Input<String?>? exactMatch,

  /// The name of the query parameter to match. The query parameter must exist in the request, in the absence of which the request match fails.
  required final pulumi.Input<String> name,

  /// Specifies that the queryParameterMatch matches if the request contains the query parameter, irrespective of whether the parameter has a value or not.
  final pulumi.Input<bool?>? presentMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatch': ?exactMatch,
      'name': name,
      'presentMatch': ?presentMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatch: pulumi.decodeOptionalInput(
        map['exactMatch'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      presentMatch: pulumi.decodeOptionalInput(
        map['presentMatch'],
        pulumi.decodeBool,
      ),
    );
  }
}
