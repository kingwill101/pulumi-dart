// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dashboard_get_dashboard_definition_args_doc}
/// Arguments for getDashboardDefinition.
/// {@endtemplate}
/// {@macro pulumi_dashboard_get_dashboard_definition_args_doc}
class const GetDashboardDefinitionArgs({
  /// The name of the Azure Managed Dashboard.
  required final pulumi.Input<String> dashboardName,

  /// The name of the Dashboard Definition.
  required final pulumi.Input<String> definitionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardName': dashboardName,
      'definitionName': definitionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardName: pulumi.decodeInput(
        map['dashboardName'],
        pulumi.decodeString,
      ),
      definitionName: pulumi.decodeInput(
        map['definitionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
