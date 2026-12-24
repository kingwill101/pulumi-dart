// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for the url rewrite action.
class const UrlRewriteActionParametersResponse({
  /// Define the relative URL to which the above requests will be rewritten by.
  required final pulumi.Input<String> destination,

  /// Whether to preserve unmatched path. Default value is true.
  final pulumi.Input<bool?>? preserveUnmatchedPath,

  /// define a request URI pattern that identifies the type of requests that may be rewritten. If value is blank, all strings are matched.
  required final pulumi.Input<String> sourcePattern,

  /// Expected value is 'DeliveryRuleUrlRewriteActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'preserveUnmatchedPath': ?preserveUnmatchedPath,
      'sourcePattern': sourcePattern,
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      preserveUnmatchedPath: pulumi.decodeOptionalInput(
        map['preserveUnmatchedPath'],
        pulumi.decodeBool,
      ),
      sourcePattern: pulumi.decodeInput(
        map['sourcePattern'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
