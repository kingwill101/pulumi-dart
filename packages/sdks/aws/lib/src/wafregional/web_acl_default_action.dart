// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class WebAclDefaultAction {
  /// How you want AWS WAF Regional to respond to requests that match the settings in a rule. For example, `ALLOW`, `BLOCK` or `COUNT`.
  final pulumi.Input<String> type;

  /// Creates a new [WebAclDefaultAction].
  /// [type] How you want AWS WAF Regional to respond to requests that match the settings in a rule. For example, `ALLOW`, `BLOCK` or `COUNT`.
  const WebAclDefaultAction({
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
    };
  }

  factory WebAclDefaultAction.fromMap(Map<String, dynamic> map) {
    return WebAclDefaultAction(
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
