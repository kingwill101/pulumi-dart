// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_agfoodplatform_get_solution_args_doc}
/// Arguments for getSolution.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_get_solution_args_doc}
class const GetSolutionArgs({
  /// DataManagerForAgriculture resource name.
  required final pulumi.Input<String> dataManagerForAgricultureResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SolutionId for Data Manager For Agriculture Resource.
  required final pulumi.Input<String> solutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataManagerForAgricultureResourceName':
          dataManagerForAgricultureResourceName,
      'resourceGroupName': resourceGroupName,
      'solutionId': solutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataManagerForAgricultureResourceName: pulumi.decodeInput(
        map['dataManagerForAgricultureResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionId: pulumi.decodeInput(map['solutionId'], pulumi.decodeString),
    );
  }
}
