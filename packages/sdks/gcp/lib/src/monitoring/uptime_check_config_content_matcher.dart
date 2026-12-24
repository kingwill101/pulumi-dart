// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uptime_check_config_content_matcher_json_path_matcher.dart';

class const UptimeCheckConfigContentMatcher({
  /// String or regex content to match (max 1024 bytes)
  required final pulumi.Input<String> content,

  /// Information needed to perform a JSONPath content match. Used for `ContentMatcherOption::MATCHES_JSON_PATH` and `ContentMatcherOption::NOT_MATCHES_JSON_PATH`.
  /// Structure is documented below.
  final pulumi.Input<UptimeCheckConfigContentMatcherJsonPathMatcher?>?
  jsonPathMatcher,

  /// The type of content matcher that will be applied to the server output, compared to the content string when the check is run.
  /// Default value is `CONTAINS_STRING`.
  /// Possible values are: `CONTAINS_STRING`, `NOT_CONTAINS_STRING`, `MATCHES_REGEX`, `NOT_MATCHES_REGEX`, `MATCHES_JSON_PATH`, `NOT_MATCHES_JSON_PATH`.
  final pulumi.Input<String?>? matcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'jsonPathMatcher':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigContentMatcherJsonPathMatcher,
            Map<String, dynamic>
          >(jsonPathMatcher, (value) => value.toMap()),
      'matcher': ?matcher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      jsonPathMatcher: pulumi.decodeOptionalObjectInput(
        map['jsonPathMatcher'],
        UptimeCheckConfigContentMatcherJsonPathMatcher.fromMap,
      ),
      matcher: pulumi.decodeOptionalInput(map['matcher'], pulumi.decodeString),
    );
  }
}
