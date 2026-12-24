// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_policy_document_attachment_policy_action.dart';
import 'get_core_network_policy_document_attachment_policy_condition.dart';

class const GetCoreNetworkPolicyDocumentAttachmentPolicy({
  /// Action to take when a condition is true. Detailed Below.
  required final pulumi.Input<
    GetCoreNetworkPolicyDocumentAttachmentPolicyAction
  >
  action,

  /// Valid values include `and` or `or`. This is a mandatory parameter only if you have more than one condition. The `conditionLogic` apply to all of the conditions for a rule, which also means nested conditions of `and` or `or` are not supported. Use `or` if you want to associate the attachment with the segment by either the segment name or attachment tag value, or by the chosen conditions. Use `and` if you want to associate the attachment with the segment by either the segment name or attachment tag value and by the chosen conditions. Detailed Below.
  final pulumi.Input<String?>? conditionLogic,

  /// Block argument. Detailed Below.
  required final pulumi.Input<
    List<GetCoreNetworkPolicyDocumentAttachmentPolicyCondition>
  >
  conditions,

  /// User-defined description that further helps identify the rule.
  final pulumi.Input<String?>? description,

  /// Integer from `1` to `65535` indicating the rule's order number. Rules are processed in order from the lowest numbered rule to the highest. Rules stop processing when a rule is matched. It's important to make sure that you number your rules in the exact order that you want them processed.
  required final pulumi.Input<int> ruleNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            GetCoreNetworkPolicyDocumentAttachmentPolicyAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'conditionLogic': ?conditionLogic,
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetCoreNetworkPolicyDocumentAttachmentPolicyCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoreNetworkPolicyDocumentAttachmentPolicyCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'ruleNumber': ruleNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        GetCoreNetworkPolicyDocumentAttachmentPolicyAction.fromMap,
      ),
      conditionLogic: pulumi.decodeOptionalInput(
        map['conditionLogic'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkPolicyDocumentAttachmentPolicyCondition.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ruleNumber: pulumi.decodeInput(map['ruleNumber'], pulumi.decodeInt),
    );
  }
}
