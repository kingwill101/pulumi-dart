// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_path_matcher_response.dart';

/// Optional. Used to perform content matching. This allows matching based on substrings and regular expressions, together with their negations. Only the first 4 MB of an HTTP or HTTPS check's response (and the first 1 MB of a TCP check's response) are examined for purposes of content matching.
class const ContentMatcherResponse({
  /// String, regex or JSON content to match. Maximum 1024 bytes. An empty content string indicates no content matching is to be performed.
  required final pulumi.Input<String> content,

  /// Matcher information for MATCHES_JSON_PATH and NOT_MATCHES_JSON_PATH
  required final pulumi.Input<JsonPathMatcherResponse> jsonPathMatcher,

  /// The type of content matcher that will be applied to the server output, compared to the content string when the check is run.
  required final pulumi.Input<String> matcher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'jsonPathMatcher':
          pulumi.Input.mapInputValue<
            JsonPathMatcherResponse,
            Map<String, dynamic>
          >(jsonPathMatcher, (value) => value.toMap()),
      'matcher': matcher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      jsonPathMatcher: pulumi.decodeObjectInput(
        map['jsonPathMatcher'],
        JsonPathMatcherResponse.fromMap,
      ),
      matcher: pulumi.decodeInput(map['matcher'], pulumi.decodeString),
    );
  }
}
