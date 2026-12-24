// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_transform_url_rewrite_config_rewrite.dart';

class const ListenerRuleTransformUrlRewriteConfig({
  /// Block for URL rewrite configuration. Only one block is accepted. See Rewrite Blocks below.
  final pulumi.Input<ListenerRuleTransformUrlRewriteConfigRewrite?>? rewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rewrite':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleTransformUrlRewriteConfigRewrite,
            Map<String, dynamic>
          >(rewrite, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rewrite: pulumi.decodeOptionalObjectInput(
        map['rewrite'],
        ListenerRuleTransformUrlRewriteConfigRewrite.fromMap,
      ),
    );
  }
}
