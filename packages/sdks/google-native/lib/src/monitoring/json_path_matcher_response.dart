// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information needed to perform a JSONPath content match. Used for ContentMatcherOption::MATCHES_JSON_PATH and ContentMatcherOption::NOT_MATCHES_JSON_PATH.
class const JsonPathMatcherResponse({
  /// The type of JSONPath match that will be applied to the JSON output (ContentMatcher.content)
  required final pulumi.Input<String> jsonMatcher,

  /// JSONPath within the response output pointing to the expected ContentMatcher::content to match against.
  required final pulumi.Input<String> jsonPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonMatcher': jsonMatcher, 'jsonPath': jsonPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonMatcher: pulumi.decodeInput(map['jsonMatcher'], pulumi.decodeString),
      jsonPath: pulumi.decodeInput(map['jsonPath'], pulumi.decodeString),
    );
  }
}
