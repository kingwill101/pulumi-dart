// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_oms_agent_oms_agent_identity.dart';

class const KubernetesClusterOmsAgent({
  /// The ID of the Log Analytics Workspace which the OMS Agent should send data to.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// Is managed identity authentication for monitoring enabled?
  final pulumi.Input<bool?>? msiAuthForMonitoringEnabled,

  /// An `omsAgentIdentity` block is exported. The exported attributes are defined below.
  final pulumi.Input<List<KubernetesClusterOmsAgentOmsAgentIdentity>?>?
  omsAgentIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'msiAuthForMonitoringEnabled': ?msiAuthForMonitoringEnabled,
      'omsAgentIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterOmsAgentOmsAgentIdentity>,
            List<Map<String, dynamic>>
          >(
            omsAgentIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterOmsAgentOmsAgentIdentity,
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
      msiAuthForMonitoringEnabled: pulumi.decodeOptionalInput(
        map['msiAuthForMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      omsAgentIdentities: pulumi.decodeOptionalInput(
        map['omsAgentIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterOmsAgentOmsAgentIdentity.fromMap,
        ),
      ),
    );
  }
}
