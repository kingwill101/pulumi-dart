// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleOverrideAction({
  /// Override the rule action with count.
  final pulumi.Input<Map<String, dynamic>?>? count,

  /// Don't override the rule action.
  final pulumi.Input<Map<String, dynamic>?>? none,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'none': ?none};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(
        map['count'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      none: pulumi.decodeOptionalInput(
        map['none'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
