import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of StatefulRuleGroupOverride
class const StatefulRuleGroupOverrideResponse({
  /// Property action
  final pulumi.Input<String?>? action,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
    );
  }
}
