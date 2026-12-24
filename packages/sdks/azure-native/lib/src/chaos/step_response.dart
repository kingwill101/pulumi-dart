// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'branch_response.dart';

/// Model that represents a step in the Experiment resource.
class const StepResponse({
  /// List of branches.
  required final pulumi.Input<List<BranchResponse>> branches,

  /// String of the step name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches':
          pulumi.Input.mapInputValue<
            List<BranchResponse>,
            List<Map<String, dynamic>>
          >(
            branches,
            (value) =>
                pulumi.Input.encodeList<BranchResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeInput(
        map['branches'],
        (value) => pulumi.decodeObjectList(value, BranchResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
