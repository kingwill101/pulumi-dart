// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_action_block_custom_response.dart';

class const WebAclRuleActionBlock({
  /// Custom response configuration. See Custom Response below.
  final pulumi.Input<WebAclRuleActionBlockCustomResponse?>? customResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponse':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleActionBlockCustomResponse,
            Map<String, dynamic>
          >(customResponse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponse: pulumi.decodeOptionalObjectInput(
        map['customResponse'],
        WebAclRuleActionBlockCustomResponse.fromMap,
      ),
    );
  }
}
