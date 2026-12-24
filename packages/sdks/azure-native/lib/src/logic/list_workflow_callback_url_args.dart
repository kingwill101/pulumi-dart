// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_workflow_callback_url_args_doc}
/// Arguments for listWorkflowCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_logic_list_workflow_callback_url_args_doc}
class const ListWorkflowCallbackUrlArgs({
  /// The key type.
  final pulumi.Input<dynamic>? keyType,

  /// The expiry time.
  final pulumi.Input<String?>? notAfter,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The workflow name.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyType': ?keyType,
      'notAfter': ?notAfter,
      'resourceGroupName': resourceGroupName,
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
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
