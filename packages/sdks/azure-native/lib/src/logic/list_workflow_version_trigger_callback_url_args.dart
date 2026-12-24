// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_workflow_version_trigger_callback_url_args_doc}
/// Arguments for listWorkflowVersionTriggerCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_logic_list_workflow_version_trigger_callback_url_args_doc}
class const ListWorkflowVersionTriggerCallbackUrlArgs({
  /// The key type.
  final pulumi.Input<dynamic>? keyType,

  /// The expiry time.
  final pulumi.Input<String?>? notAfter,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The workflow trigger name.
  required final pulumi.Input<String> triggerName,

  /// The workflow versionId.
  required final pulumi.Input<String> versionId,

  /// The workflow name.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyType': ?keyType,
      'notAfter': ?notAfter,
      'resourceGroupName': resourceGroupName,
      'triggerName': triggerName,
      'versionId': versionId,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyType: pulumi.decodeOptionalInput(map['keyType'], (value) => value),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
