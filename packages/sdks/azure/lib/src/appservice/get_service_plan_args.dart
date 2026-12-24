// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_service_plan_get_service_plan_args_doc}
/// Arguments for getServicePlan.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_service_plan_get_service_plan_args_doc}
class const GetServicePlanArgs({
  /// The name of this Service Plan.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Service Plan exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
