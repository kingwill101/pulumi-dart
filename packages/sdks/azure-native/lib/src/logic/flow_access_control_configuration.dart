// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_access_control_configuration_policy.dart';

/// The access control configuration.
class const FlowAccessControlConfiguration({
  /// The access control configuration for workflow actions.
  final pulumi.Input<FlowAccessControlConfigurationPolicy?>? actions,

  /// The access control configuration for accessing workflow run contents.
  final pulumi.Input<FlowAccessControlConfigurationPolicy?>? contents,

  /// The access control configuration for invoking workflow triggers.
  final pulumi.Input<FlowAccessControlConfigurationPolicy?>? triggers,

  /// The access control configuration for workflow management.
  final pulumi.Input<FlowAccessControlConfigurationPolicy?>? workflowManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicy,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'contents':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicy,
            Map<String, dynamic>
          >(contents, (value) => value.toMap()),
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicy,
            Map<String, dynamic>
          >(triggers, (value) => value.toMap()),
      'workflowManagement':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicy,
            Map<String, dynamic>
          >(workflowManagement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalObjectInput(
        map['actions'],
        FlowAccessControlConfigurationPolicy.fromMap,
      ),
      contents: pulumi.decodeOptionalObjectInput(
        map['contents'],
        FlowAccessControlConfigurationPolicy.fromMap,
      ),
      triggers: pulumi.decodeOptionalObjectInput(
        map['triggers'],
        FlowAccessControlConfigurationPolicy.fromMap,
      ),
      workflowManagement: pulumi.decodeOptionalObjectInput(
        map['workflowManagement'],
        FlowAccessControlConfigurationPolicy.fromMap,
      ),
    );
  }
}
