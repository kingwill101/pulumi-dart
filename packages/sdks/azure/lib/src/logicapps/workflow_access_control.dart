// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_access_control_action.dart';
import 'workflow_access_control_content.dart';
import 'workflow_access_control_trigger.dart';
import 'workflow_access_control_workflow_management.dart';

class const WorkflowAccessControl({
  /// A `action` block as defined below.
  final pulumi.Input<WorkflowAccessControlAction?>? action,

  /// A `content` block as defined below.
  final pulumi.Input<WorkflowAccessControlContent?>? content,

  /// A `trigger` block as defined below.
  final pulumi.Input<WorkflowAccessControlTrigger?>? trigger,

  /// A `workflowManagement` block as defined below.
  final pulumi.Input<WorkflowAccessControlWorkflowManagement?>?
  workflowManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowAccessControlAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowAccessControlContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowAccessControlTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
      'workflowManagement':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowAccessControlWorkflowManagement,
            Map<String, dynamic>
          >(workflowManagement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        WorkflowAccessControlAction.fromMap,
      ),
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        WorkflowAccessControlContent.fromMap,
      ),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        WorkflowAccessControlTrigger.fromMap,
      ),
      workflowManagement: pulumi.decodeOptionalObjectInput(
        map['workflowManagement'],
        WorkflowAccessControlWorkflowManagement.fromMap,
      ),
    );
  }
}
