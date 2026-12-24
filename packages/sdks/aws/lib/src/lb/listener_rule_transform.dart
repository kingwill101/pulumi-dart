// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_transform_host_header_rewrite_config.dart';
import 'listener_rule_transform_url_rewrite_config.dart';

class const ListenerRuleTransform({
  /// Configuration block for host header rewrite. Required if `type` is `host-header-rewrite`. See Host Header Rewrite Config Blocks below.
  final pulumi.Input<ListenerRuleTransformHostHeaderRewriteConfig?>?
  hostHeaderRewriteConfig,

  /// Type of transform. Valid values are `host-header-rewrite` and `url-rewrite`.
  required final pulumi.Input<String> type,

  /// Configuration block for URL rewrite. Required if `type` is `url-rewrite`. See URL Rewrite Config Blocks below.
  final pulumi.Input<ListenerRuleTransformUrlRewriteConfig?>? urlRewriteConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostHeaderRewriteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleTransformHostHeaderRewriteConfig,
            Map<String, dynamic>
          >(hostHeaderRewriteConfig, (value) => value.toMap()),
      'type': type,
      'urlRewriteConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleTransformUrlRewriteConfig,
            Map<String, dynamic>
          >(urlRewriteConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostHeaderRewriteConfig: pulumi.decodeOptionalObjectInput(
        map['hostHeaderRewriteConfig'],
        ListenerRuleTransformHostHeaderRewriteConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      urlRewriteConfig: pulumi.decodeOptionalObjectInput(
        map['urlRewriteConfig'],
        ListenerRuleTransformUrlRewriteConfig.fromMap,
      ),
    );
  }
}
