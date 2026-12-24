// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_timeseriesinsights_get_access_policy_args_doc}
/// Arguments for getAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_get_access_policy_args_doc}
class const GetAccessPolicyArgs({
  /// The name of the Time Series Insights access policy associated with the specified environment.
  required final pulumi.Input<String> accessPolicyName,

  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': accessPolicyName,
      'environmentName': environmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
