// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_reference_sets_ip_set_reference.dart';

class const RuleGroupRuleGroupReferenceSets({
  /// Set of configuration blocks that define the IP Set Reference information. See `ipSetReferences` below for details.
  final pulumi.Input<List<RuleGroupRuleGroupReferenceSetsIpSetReference>?>?
  ipSetReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSetReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupRuleGroupReferenceSetsIpSetReference>,
            List<Map<String, dynamic>>
          >(
            ipSetReferences,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupReferenceSetsIpSetReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSetReferences: pulumi.decodeOptionalInput(
        map['ipSetReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupReferenceSetsIpSetReference.fromMap,
        ),
      ),
    );
  }
}
