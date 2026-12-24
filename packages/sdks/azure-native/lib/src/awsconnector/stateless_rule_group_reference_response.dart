// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of StatelessRuleGroupReference
class const StatelessRuleGroupReferenceResponse({
  /// Property priority
  final pulumi.Input<int?>? priority,

  /// A resource ARN.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priority': ?priority,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
