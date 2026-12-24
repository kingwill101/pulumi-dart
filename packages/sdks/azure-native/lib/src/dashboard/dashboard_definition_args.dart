// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_definition_properties.dart';

/// {@template pulumi_dashboard_dashboard_definition_args_doc}
/// The set of arguments for DashboardDefinition.
/// {@endtemplate}
/// {@macro pulumi_dashboard_dashboard_definition_args_doc}
class const DashboardDefinitionArgs({
  /// The name of the Azure Managed Dashboard.
  required final pulumi.Input<String> dashboardName,

  /// The name of the Dashboard Definition.
  final pulumi.Input<String?>? definitionName,

  /// Properties specific to the dashboard definition resource.
  final pulumi.Input<DashboardDefinitionProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardName': dashboardName,
      'definitionName': ?definitionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDefinitionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardName: pulumi.decodeInput(
        map['dashboardName'],
        pulumi.decodeString,
      ),
      definitionName: pulumi.decodeOptionalInput(
        map['definitionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DashboardDefinitionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
