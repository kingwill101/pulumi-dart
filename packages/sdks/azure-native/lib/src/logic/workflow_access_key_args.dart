// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_workflow_access_key_args_doc}
/// The set of arguments for WorkflowAccessKey.
/// {@endtemplate}
/// {@macro pulumi_logic_workflow_access_key_args_doc}
class const WorkflowAccessKeyArgs({
  /// The workflow access key name.
  final pulumi.Input<String?>? accessKeyName,

  /// Gets or sets the resource id.
  final pulumi.Input<String?>? id,

  /// Gets or sets the not-after time.
  final pulumi.Input<String?>? notAfter,

  /// Gets or sets the not-before time.
  final pulumi.Input<String?>? notBefore,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The workflow name.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyName': ?accessKeyName,
      'id': ?id,
      'notAfter': ?notAfter,
      'notBefore': ?notBefore,
      'resourceGroupName': resourceGroupName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyName: pulumi.decodeOptionalInput(
        map['accessKeyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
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
