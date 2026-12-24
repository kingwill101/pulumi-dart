// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_timeseriesinsights_get_reference_data_set_args_doc}
/// Arguments for getReferenceDataSet.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_get_reference_data_set_args_doc}
class const GetReferenceDataSetArgs({
  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// The name of the Time Series Insights reference data set associated with the specified environment.
  required final pulumi.Input<String> referenceDataSetName,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'referenceDataSetName': referenceDataSetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      referenceDataSetName: pulumi.decodeInput(
        map['referenceDataSetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
