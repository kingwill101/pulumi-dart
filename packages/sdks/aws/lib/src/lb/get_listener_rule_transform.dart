// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_transform_host_header_rewrite_config.dart';
import 'get_listener_rule_transform_url_rewrite_config.dart';

class const GetListenerRuleTransform({
  /// Block for host header rewrite. Detailed below.
  final pulumi.Input<List<GetListenerRuleTransformHostHeaderRewriteConfig>?>?
  hostHeaderRewriteConfigs,

  /// Type of transform.
  required final pulumi.Input<String> type,

  /// Block for URL rewrite. Detailed below.
  final pulumi.Input<List<GetListenerRuleTransformUrlRewriteConfig>?>?
  urlRewriteConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostHeaderRewriteConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleTransformHostHeaderRewriteConfig>,
            List<Map<String, dynamic>>
          >(
            hostHeaderRewriteConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleTransformHostHeaderRewriteConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'urlRewriteConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleTransformUrlRewriteConfig>,
            List<Map<String, dynamic>>
          >(
            urlRewriteConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleTransformUrlRewriteConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostHeaderRewriteConfigs: pulumi.decodeOptionalInput(
        map['hostHeaderRewriteConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleTransformHostHeaderRewriteConfig.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      urlRewriteConfigs: pulumi.decodeOptionalInput(
        map['urlRewriteConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleTransformUrlRewriteConfig.fromMap,
        ),
      ),
    );
  }
}
