// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_default_action_allow.dart';
import 'web_acl_default_action_block.dart';

class const WebAclDefaultAction({
  /// Allows requests by default. See `allow` below for details.
  final pulumi.Input<WebAclDefaultActionAllow?>? allow,

  /// Blocks requests by default. See `block` below for details.
  final pulumi.Input<WebAclDefaultActionBlock?>? block,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclDefaultActionAllow,
            Map<String, dynamic>
          >(allow, (value) => value.toMap()),
      'block':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclDefaultActionBlock,
            Map<String, dynamic>
          >(block, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalObjectInput(
        map['allow'],
        WebAclDefaultActionAllow.fromMap,
      ),
      block: pulumi.decodeOptionalObjectInput(
        map['block'],
        WebAclDefaultActionBlock.fromMap,
      ),
    );
  }
}
