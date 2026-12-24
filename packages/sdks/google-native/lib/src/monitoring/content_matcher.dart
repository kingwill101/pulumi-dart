// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_matcher_matcher.dart';
import 'json_path_matcher.dart';

/// Optional. Used to perform content matching. This allows matching based on substrings and regular expressions, together with their negations. Only the first 4 MB of an HTTP or HTTPS check's response (and the first 1 MB of a TCP check's response) are examined for purposes of content matching.
class const ContentMatcher({
  /// String, regex or JSON content to match. Maximum 1024 bytes. An empty content string indicates no content matching is to be performed.
  final pulumi.Input<String?>? content,

  /// Matcher information for MATCHES_JSON_PATH and NOT_MATCHES_JSON_PATH
  final pulumi.Input<JsonPathMatcher?>? jsonPathMatcher,

  /// The type of content matcher that will be applied to the server output, compared to the content string when the check is run.
  final pulumi.Input<ContentMatcherMatcher?>? matcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'jsonPathMatcher':
          ?pulumi.Input.mapOptionalInputValue<
            JsonPathMatcher,
            Map<String, dynamic>
          >(jsonPathMatcher, (value) => value.toMap()),
      'matcher':
          ?pulumi.Input.mapOptionalInputValue<ContentMatcherMatcher, String>(
            matcher,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      jsonPathMatcher: pulumi.decodeOptionalObjectInput(
        map['jsonPathMatcher'],
        JsonPathMatcher.fromMap,
      ),
      matcher: pulumi.decodeEnumOptionalInput(
        map['matcher'],
        ContentMatcherMatcher.fromValue,
      ),
    );
  }
}
