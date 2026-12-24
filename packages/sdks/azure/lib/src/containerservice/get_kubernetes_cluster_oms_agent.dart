// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_oms_agent_oms_agent_identity.dart';

class const GetKubernetesClusterOmsAgent({
  /// The ID of the Log Analytics Workspace to which the OMS Agent should send data.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// Is managed identity authentication for monitoring enabled?
  required final pulumi.Input<bool> msiAuthForMonitoringEnabled,

  /// An `omsAgentIdentity` block as defined below.
  required final pulumi.Input<
    List<GetKubernetesClusterOmsAgentOmsAgentIdentity>
  >
  omsAgentIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'msiAuthForMonitoringEnabled': msiAuthForMonitoringEnabled,
      'omsAgentIdentities':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterOmsAgentOmsAgentIdentity>,
            List<Map<String, dynamic>>
          >(
            omsAgentIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterOmsAgentOmsAgentIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      msiAuthForMonitoringEnabled: pulumi.decodeInput(
        map['msiAuthForMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      omsAgentIdentities: pulumi.decodeInput(
        map['omsAgentIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterOmsAgentOmsAgentIdentity.fromMap,
        ),
      ),
    );
  }
}
