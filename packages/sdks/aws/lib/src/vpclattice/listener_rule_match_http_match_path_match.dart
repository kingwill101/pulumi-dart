// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_match_http_match_path_match_match.dart';

class const ListenerRuleMatchHttpMatchPathMatch({
  /// Whether the match is case sensitive. Default is `false`.
  final pulumi.Input<bool?>? caseSensitive,

  /// Path match type. See `match.http_match.path_match.match` Block for details.
  required final pulumi.Input<ListenerRuleMatchHttpMatchPathMatchMatch> match,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': ?caseSensitive,
      'match':
          pulumi.Input.mapInputValue<
            ListenerRuleMatchHttpMatchPathMatchMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        ListenerRuleMatchHttpMatchPathMatchMatch.fromMap,
      ),
    );
  }
}
