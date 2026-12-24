// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAntiDdosRuleSetClientSideActionConfigChallengeExemptUriRegularExpression({
  /// Regular expression pattern to match against the web request component.
  final pulumi.Input<String?>? regexString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regexString': ?regexString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regexString: pulumi.decodeOptionalInput(
        map['regexString'],
        pulumi.decodeString,
      ),
    );
  }
}
