// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_reference_sets_ip_set_reference_ip_set_reference.dart';

class const RuleGroupRuleGroupReferenceSetsIpSetReference({
  /// Configuration block that defines the IP Reference information. See `ipSetReference` below for details.
  required final pulumi.Input<
    List<RuleGroupRuleGroupReferenceSetsIpSetReferenceIpSetReference>
  >
  ipSetReferences,

  /// Unique alphanumeric string to identify the `ipSet`.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSetReferences':
          pulumi.Input.mapInputValue<
            List<RuleGroupRuleGroupReferenceSetsIpSetReferenceIpSetReference>,
            List<Map<String, dynamic>>
          >(
            ipSetReferences,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupReferenceSetsIpSetReferenceIpSetReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'key': key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSetReferences: pulumi.decodeInput(
        map['ipSetReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupReferenceSetsIpSetReferenceIpSetReference.fromMap,
        ),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
