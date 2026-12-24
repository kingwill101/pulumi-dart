// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UptimeCheckConfigContentMatcherJsonPathMatcher({
  /// Options to perform JSONPath content matching.
  /// Default value is `EXACT_MATCH`.
  /// Possible values are: `EXACT_MATCH`, `REGEX_MATCH`.
  final pulumi.Input<String?>? jsonMatcher,

  /// JSONPath within the response output pointing to the expected `ContentMatcher::content` to match against.
  required final pulumi.Input<String> jsonPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jsonMatcher': ?jsonMatcher, 'jsonPath': jsonPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonMatcher: pulumi.decodeOptionalInput(
        map['jsonMatcher'],
        pulumi.decodeString,
      ),
      jsonPath: pulumi.decodeInput(map['jsonPath'], pulumi.decodeString),
    );
  }
}
