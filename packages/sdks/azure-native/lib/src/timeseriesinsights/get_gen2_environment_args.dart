// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_timeseriesinsights_get_gen2_environment_args_doc}
/// Arguments for getGen2Environment.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_get_gen2_environment_args_doc}
class const GetGen2EnvironmentArgs({
  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// Setting $expand=status will include the status of the internal services of the environment in the Time Series Insights service.
  final pulumi.Input<String?>? expand,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
