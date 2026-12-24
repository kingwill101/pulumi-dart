// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_access_control_trigger_open_authentication_policy_claim.dart';

class const WorkflowAccessControlTriggerOpenAuthenticationPolicy({
  /// A `claim` block as defined below.
  required final pulumi.Input<
    List<WorkflowAccessControlTriggerOpenAuthenticationPolicyClaim>
  >
  claims,

  /// The OAuth policy name for the Logic App Workflow.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          pulumi.Input.mapInputValue<
            List<WorkflowAccessControlTriggerOpenAuthenticationPolicyClaim>,
            List<Map<String, dynamic>>
          >(
            claims,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowAccessControlTriggerOpenAuthenticationPolicyClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeInput(
        map['claims'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowAccessControlTriggerOpenAuthenticationPolicyClaim.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
