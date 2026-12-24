// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_get_user_solution_args_doc}
/// Arguments for getUserSolution.
/// {@endtemplate}
/// {@macro pulumi_marketplace_get_user_solution_args_doc}
class const GetUserSolutionArgs({
  /// The solution id
  required final pulumi.Input<String> solutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'solutionId': solutionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      solutionId: pulumi.decodeInput(map['solutionId'], pulumi.decodeString),
    );
  }
}
