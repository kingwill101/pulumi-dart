// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'page_rule_actions_cache_key_fields_cookie.dart';
import 'page_rule_actions_cache_key_fields_header.dart';
import 'page_rule_actions_cache_key_fields_host.dart';
import 'page_rule_actions_cache_key_fields_query_string.dart';
import 'page_rule_actions_cache_key_fields_user.dart';

class const PageRuleActionsCacheKeyFields({
  final pulumi.Input<PageRuleActionsCacheKeyFieldsCookie?>? cookie,
  final pulumi.Input<PageRuleActionsCacheKeyFieldsHeader?>? header,
  final pulumi.Input<PageRuleActionsCacheKeyFieldsHost?>? host,
  final pulumi.Input<PageRuleActionsCacheKeyFieldsQueryString?>? queryString,
  final pulumi.Input<PageRuleActionsCacheKeyFieldsUser?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookie':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsCacheKeyFieldsCookie,
            Map<String, dynamic>
          >(cookie, (value) => value.toMap()),
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsCacheKeyFieldsHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsCacheKeyFieldsHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'queryString':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsCacheKeyFieldsQueryString,
            Map<String, dynamic>
          >(queryString, (value) => value.toMap()),
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            PageRuleActionsCacheKeyFieldsUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookie: pulumi.decodeOptionalObjectInput(
        map['cookie'],
        PageRuleActionsCacheKeyFieldsCookie.fromMap,
      ),
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        PageRuleActionsCacheKeyFieldsHeader.fromMap,
      ),
      host: pulumi.decodeOptionalObjectInput(
        map['host'],
        PageRuleActionsCacheKeyFieldsHost.fromMap,
      ),
      queryString: pulumi.decodeOptionalObjectInput(
        map['queryString'],
        PageRuleActionsCacheKeyFieldsQueryString.fromMap,
      ),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        PageRuleActionsCacheKeyFieldsUser.fromMap,
      ),
    );
  }
}
