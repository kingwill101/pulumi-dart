// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_transform_host_header_rewrite_config_rewrite.dart';

class const GetListenerRuleTransformHostHeaderRewriteConfig({
  /// Block for URL rewrite configuration. Detailed below.
  final pulumi.Input<
    List<GetListenerRuleTransformHostHeaderRewriteConfigRewrite>?
  >?
  rewrites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rewrites':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleTransformHostHeaderRewriteConfigRewrite>,
            List<Map<String, dynamic>>
          >(
            rewrites,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleTransformHostHeaderRewriteConfigRewrite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rewrites: pulumi.decodeOptionalInput(
        map['rewrites'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleTransformHostHeaderRewriteConfigRewrite.fromMap,
        ),
      ),
    );
  }
}
