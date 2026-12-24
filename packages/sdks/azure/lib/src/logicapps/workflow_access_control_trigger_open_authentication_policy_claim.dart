// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowAccessControlTriggerOpenAuthenticationPolicyClaim({
  /// The name of the OAuth policy claim for the Logic App Workflow.
  required final pulumi.Input<String> name,

  /// The value of the OAuth policy claim for the Logic App Workflow.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
