// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifications to match a query parameter in the request.
class const HttpRouteQueryParameterMatchResponseNetworkservicesV1beta1({
  /// The value of the query parameter must exactly match the contents of exact_match. Only one of exact_match, regex_match, or present_match must be set.
  required final pulumi.Input<String> exactMatch,

  /// Specifies that the QueryParameterMatcher matches if request contains query parameter, irrespective of whether the parameter has a value or not. Only one of exact_match, regex_match, or present_match must be set.
  required final pulumi.Input<bool> presentMatch,

  /// The name of the query parameter to match.
  required final pulumi.Input<String> queryParameter,

  /// The value of the query parameter must match the regular expression specified by regex_match. For regular expression grammar, please see https://github.com/google/re2/wiki/Syntax Only one of exact_match, regex_match, or present_match must be set.
  required final pulumi.Input<String> regexMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatch': exactMatch,
      'presentMatch': presentMatch,
      'queryParameter': queryParameter,
      'regexMatch': regexMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatch: pulumi.decodeInput(map['exactMatch'], pulumi.decodeString),
      presentMatch: pulumi.decodeInput(map['presentMatch'], pulumi.decodeBool),
      queryParameter: pulumi.decodeInput(
        map['queryParameter'],
        pulumi.decodeString,
      ),
      regexMatch: pulumi.decodeInput(map['regexMatch'], pulumi.decodeString),
    );
  }
}
