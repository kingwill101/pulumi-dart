// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupReferenceSetsIpSetReferenceIpSetReference({
  /// Set of Managed Prefix IP ARN(s)
  required final pulumi.Input<String> referenceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceArn': referenceArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceArn: pulumi.decodeInput(
        map['referenceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
