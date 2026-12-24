// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureresiliencemanagement_get_usage_plan_args_doc}
/// Arguments for getUsagePlan.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_get_usage_plan_args_doc}
class const GetUsagePlanArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the usage plan.
  required final pulumi.Input<String> usagePlanName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'usagePlanName': usagePlanName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      usagePlanName: pulumi.decodeInput(
        map['usagePlanName'],
        pulumi.decodeString,
      ),
    );
  }
}
