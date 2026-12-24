// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_approval_args_doc}
/// Arguments for getApproval.
/// {@endtemplate}
/// {@macro pulumi_mission_get_approval_args_doc}
class const GetApprovalArgs({
  /// The name of the approvals resource.
  required final pulumi.Input<String> approvalName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalName': approvalName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalName: pulumi.decodeInput(
        map['approvalName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
