// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'solution_properties.dart';

/// {@template pulumi_agfoodplatform_solution_args_doc}
/// The set of arguments for Solution.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_solution_args_doc}
class const SolutionArgs({
  /// DataManagerForAgriculture resource name.
  required final pulumi.Input<String> dataManagerForAgricultureResourceName,

  /// Solution resource properties.
  final pulumi.Input<SolutionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SolutionId for Data Manager For Agriculture Resource.
  final pulumi.Input<String?>? solutionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataManagerForAgricultureResourceName':
          dataManagerForAgricultureResourceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SolutionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'solutionId': ?solutionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataManagerForAgricultureResourceName: pulumi.decodeInput(
        map['dataManagerForAgricultureResourceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SolutionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      solutionId: pulumi.decodeOptionalInput(
        map['solutionId'],
        pulumi.decodeString,
      ),
    );
  }
}
