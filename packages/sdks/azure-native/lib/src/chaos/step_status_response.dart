// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'branch_status_response.dart';

/// Model that represents the a list of branches and branch statuses.
class const StepStatusResponse({
  /// The array of branches.
  required final pulumi.Input<List<BranchStatusResponse>> branches,

  /// The value of the status of the step.
  required final pulumi.Input<String> status,

  /// The id of the step.
  required final pulumi.Input<String> stepId,

  /// The name of the step.
  required final pulumi.Input<String> stepName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches':
          pulumi.Input.mapInputValue<
            List<BranchStatusResponse>,
            List<Map<String, dynamic>>
          >(
            branches,
            (value) =>
                pulumi.Input.encodeList<
                  BranchStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
      'stepId': stepId,
      'stepName': stepName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeInput(
        map['branches'],
        (value) => pulumi.decodeObjectList(value, BranchStatusResponse.fromMap),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
      stepName: pulumi.decodeInput(map['stepName'], pulumi.decodeString),
    );
  }
}
