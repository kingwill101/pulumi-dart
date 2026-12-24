// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFirewallGlobalRulestack.
class const GetFirewallGlobalRulestackResult({
  /// rulestack description
  final String? azureId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'azureId': ?azureId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureId: pulumi.decodeOptional(map['azureId'], pulumi.decodeString),
    );
  }
}
