// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_workspace_integration_response.dart';

/// GrafanaIntegrations is a bundled observability experience (e.g. pre-configured data source, tailored Grafana dashboards, alerting defaults) for common monitoring scenarios.
class const GrafanaIntegrationsResponse({
  final pulumi.Input<List<AzureMonitorWorkspaceIntegrationResponse>?>?
  azureMonitorWorkspaceIntegrations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceIntegrations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureMonitorWorkspaceIntegrationResponse>,
            List<Map<String, dynamic>>
          >(
            azureMonitorWorkspaceIntegrations,
            (value) =>
                pulumi.Input.encodeList<
                  AzureMonitorWorkspaceIntegrationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceIntegrations: pulumi.decodeOptionalInput(
        map['azureMonitorWorkspaceIntegrations'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureMonitorWorkspaceIntegrationResponse.fromMap,
        ),
      ),
    );
  }
}
