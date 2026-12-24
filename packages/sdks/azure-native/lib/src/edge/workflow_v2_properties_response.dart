// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Workflow Properties
class const WorkflowV2PropertiesResponse({
  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Workflow template Id
  required final pulumi.Input<String> workflowTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'workflowTemplateId': workflowTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      workflowTemplateId: pulumi.decodeInput(
        map['workflowTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
