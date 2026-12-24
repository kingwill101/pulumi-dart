// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_match_http_match_header_match.dart';
import 'listener_rule_match_http_match_path_match.dart';

class const ListenerRuleMatchHttpMatch({
  /// Header matches that match incoming requests based on the request header value before applying the rule action. See `headerMatches` Block for details.
  final pulumi.Input<List<ListenerRuleMatchHttpMatchHeaderMatch>?>?
  headerMatches,

  /// HTTP method type.
  final pulumi.Input<String?>? method,

  /// Path match. See `pathMatch` Block for details.
  final pulumi.Input<ListenerRuleMatchHttpMatchPathMatch?>? pathMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerMatches':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListenerRuleMatchHttpMatchHeaderMatch>,
            List<Map<String, dynamic>>
          >(
            headerMatches,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerRuleMatchHttpMatchHeaderMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method': ?method,
      'pathMatch':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleMatchHttpMatchPathMatch,
            Map<String, dynamic>
          >(pathMatch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerMatches: pulumi.decodeOptionalInput(
        map['headerMatches'],
        (value) => pulumi.decodeObjectList(
          value,
          ListenerRuleMatchHttpMatchHeaderMatch.fromMap,
        ),
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      pathMatch: pulumi.decodeOptionalObjectInput(
        map['pathMatch'],
        ListenerRuleMatchHttpMatchPathMatch.fromMap,
      ),
    );
  }
}
