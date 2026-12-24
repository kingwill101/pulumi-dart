// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcareapis_get_analytics_connector_args_doc}
/// Arguments for getAnalyticsConnector.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_get_analytics_connector_args_doc}
class const GetAnalyticsConnectorArgs({
  /// The name of Analytics Connector resource.
  required final pulumi.Input<String> analyticsConnectorName,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsConnectorName': analyticsConnectorName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsConnectorName: pulumi.decodeInput(
        map['analyticsConnectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
