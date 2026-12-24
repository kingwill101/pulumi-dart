// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testing_v1_get_test_matrix_args_doc}
/// Arguments for getTestMatrix.
/// {@endtemplate}
/// {@macro pulumi_testing_v1_get_test_matrix_args_doc}
class const GetTestMatrixArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> testMatrixId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'testMatrixId': testMatrixId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      testMatrixId: pulumi.decodeInput(
        map['testMatrixId'],
        pulumi.decodeString,
      ),
    );
  }
}
