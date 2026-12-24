// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_access_control_configuration_policy_response.dart';

/// The access control configuration.
class const FlowAccessControlConfigurationResponse({
  /// The access control configuration for workflow actions.
  final pulumi.Input<FlowAccessControlConfigurationPolicyResponse?>? actions,

  /// The access control configuration for accessing workflow run contents.
  final pulumi.Input<FlowAccessControlConfigurationPolicyResponse?>? contents,

  /// The access control configuration for invoking workflow triggers.
  final pulumi.Input<FlowAccessControlConfigurationPolicyResponse?>? triggers,

  /// The access control configuration for workflow management.
  final pulumi.Input<FlowAccessControlConfigurationPolicyResponse?>?
  workflowManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicyResponse,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'contents':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicyResponse,
            Map<String, dynamic>
          >(contents, (value) => value.toMap()),
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicyResponse,
            Map<String, dynamic>
          >(triggers, (value) => value.toMap()),
      'workflowManagement':
          ?pulumi.Input.mapOptionalInputValue<
            FlowAccessControlConfigurationPolicyResponse,
            Map<String, dynamic>
          >(workflowManagement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalObjectInput(
        map['actions'],
        FlowAccessControlConfigurationPolicyResponse.fromMap,
      ),
      contents: pulumi.decodeOptionalObjectInput(
        map['contents'],
        FlowAccessControlConfigurationPolicyResponse.fromMap,
      ),
      triggers: pulumi.decodeOptionalObjectInput(
        map['triggers'],
        FlowAccessControlConfigurationPolicyResponse.fromMap,
      ),
      workflowManagement: pulumi.decodeOptionalObjectInput(
        map['workflowManagement'],
        FlowAccessControlConfigurationPolicyResponse.fromMap,
      ),
    );
  }
}
