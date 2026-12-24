// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_match_http_match_header_match_match.dart';

class const ListenerRuleMatchHttpMatchHeaderMatch({
  /// Whether the match is case sensitive. Default is `false`.
  final pulumi.Input<bool?>? caseSensitive,

  /// Header match type. See `match.http_match.header_matches.match` Block for details.
  required final pulumi.Input<ListenerRuleMatchHttpMatchHeaderMatchMatch> match,

  /// Name of the header.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': ?caseSensitive,
      'match':
          pulumi.Input.mapInputValue<
            ListenerRuleMatchHttpMatchHeaderMatchMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': name,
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
        ListenerRuleMatchHttpMatchHeaderMatchMatch.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
