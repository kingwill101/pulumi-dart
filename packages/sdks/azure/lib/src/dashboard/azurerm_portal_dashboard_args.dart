// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dashboard_azurerm_portal_dashboard_azurerm_portal_dashboard_args_doc}
/// Arguments for azurermPortalDashboard.
/// {@endtemplate}
/// {@macro pulumi_dashboard_azurerm_portal_dashboard_azurerm_portal_dashboard_args_doc}
class const AzurermPortalDashboardArgs({
  /// JSON data representing dashboard body.
  final pulumi.Input<String?>? dashboardProperties,

  /// Specifies the display name of the shared Azure Portal Dashboard.
  final pulumi.Input<String?>? displayName,

  /// Specifies the name of the shared Azure Portal Dashboard.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the resource group the shared Azure Portal Dashboard is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardProperties': ?dashboardProperties,
      'displayName': ?displayName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardProperties: pulumi.decodeOptionalInput(
        map['dashboardProperties'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
