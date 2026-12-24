// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleMatchRuleHeaderMatch({
  /// The value of the header should exactly match contents of exactMatch.
  final pulumi.Input<String?>? exactMatch,

  /// The header name to match on.
  required final pulumi.Input<String> headerName,

  /// If set to false (default), the headerMatch is considered a match if the match criteria above are met.
  /// If set to true, the headerMatch is considered a match if the match criteria above are NOT met.
  final pulumi.Input<bool?>? invertMatch,

  /// The value of the header must start with the contents of prefixMatch.
  final pulumi.Input<String?>? prefixMatch,

  /// A header with the contents of headerName must exist. The match takes place whether or not the request's header has a value.
  final pulumi.Input<bool?>? presentMatch,

  /// The value of the header must end with the contents of suffixMatch.
  final pulumi.Input<String?>? suffixMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatch': ?exactMatch,
      'headerName': headerName,
      'invertMatch': ?invertMatch,
      'prefixMatch': ?prefixMatch,
      'presentMatch': ?presentMatch,
      'suffixMatch': ?suffixMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatch: pulumi.decodeOptionalInput(
        map['exactMatch'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      invertMatch: pulumi.decodeOptionalInput(
        map['invertMatch'],
        pulumi.decodeBool,
      ),
      prefixMatch: pulumi.decodeOptionalInput(
        map['prefixMatch'],
        pulumi.decodeString,
      ),
      presentMatch: pulumi.decodeOptionalInput(
        map['presentMatch'],
        pulumi.decodeBool,
      ),
      suffixMatch: pulumi.decodeOptionalInput(
        map['suffixMatch'],
        pulumi.decodeString,
      ),
    );
  }
}
