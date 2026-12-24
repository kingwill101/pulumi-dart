// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_status_response.dart';

/// Model that represents the a list of actions and action statuses.
class const BranchStatusResponse({
  /// The array of actions.
  required final pulumi.Input<List<ActionStatusResponse>> actions,

  /// The id of the branch status.
  required final pulumi.Input<String> branchId,

  /// The name of the branch status.
  required final pulumi.Input<String> branchName,

  /// The status of the branch.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<ActionStatusResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  ActionStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'branchId': branchId,
      'branchName': branchName,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, ActionStatusResponse.fromMap),
      ),
      branchId: pulumi.decodeInput(map['branchId'], pulumi.decodeString),
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
