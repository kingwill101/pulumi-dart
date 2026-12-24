// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_step_branch.dart';

class const ExperimentStep({
  /// One or more `branch` blocks as defined above.
  required final pulumi.Input<List<ExperimentStepBranch>> branches,

  /// The name of the Step.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches':
          pulumi.Input.mapInputValue<
            List<ExperimentStepBranch>,
            List<Map<String, dynamic>>
          >(
            branches,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentStepBranch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeInput(
        map['branches'],
        (value) => pulumi.decodeObjectList(value, ExperimentStepBranch.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
