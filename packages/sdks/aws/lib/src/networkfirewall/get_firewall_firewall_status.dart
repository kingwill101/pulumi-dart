// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_firewall_status_capacity_usage_summary.dart';
import 'get_firewall_firewall_status_sync_state.dart';
import 'get_firewall_firewall_status_transit_gateway_attachment_sync_state.dart';

class const GetFirewallFirewallStatus({
  /// Aggregated count of all resources used by reference sets in a firewall.
  required final pulumi.Input<
    List<GetFirewallFirewallStatusCapacityUsageSummary>
  >
  capacityUsageSummaries,

  /// Summary of sync states for all availability zones in which the firewall is configured.
  required final pulumi.Input<String> configurationSyncStateSummary,

  /// Current status of the firewall endpoint instantiation in the subnet.
  required final pulumi.Input<String> status,

  /// Set of subnets configured for use by the firewall.
  required final pulumi.Input<List<GetFirewallFirewallStatusSyncState>>
  syncStates,

  /// Set of transit gateway configured for use by the firewall.
  required final pulumi.Input<
    List<GetFirewallFirewallStatusTransitGatewayAttachmentSyncState>
  >
  transitGatewayAttachmentSyncStates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityUsageSummaries':
          pulumi.Input.mapInputValue<
            List<GetFirewallFirewallStatusCapacityUsageSummary>,
            List<Map<String, dynamic>>
          >(
            capacityUsageSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallFirewallStatusCapacityUsageSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationSyncStateSummary': configurationSyncStateSummary,
      'status': status,
      'syncStates':
          pulumi.Input.mapInputValue<
            List<GetFirewallFirewallStatusSyncState>,
            List<Map<String, dynamic>>
          >(
            syncStates,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallFirewallStatusSyncState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayAttachmentSyncStates':
          pulumi.Input.mapInputValue<
            List<GetFirewallFirewallStatusTransitGatewayAttachmentSyncState>,
            List<Map<String, dynamic>>
          >(
            transitGatewayAttachmentSyncStates,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallFirewallStatusTransitGatewayAttachmentSyncState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityUsageSummaries: pulumi.decodeInput(
        map['capacityUsageSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallFirewallStatusCapacityUsageSummary.fromMap,
        ),
      ),
      configurationSyncStateSummary: pulumi.decodeInput(
        map['configurationSyncStateSummary'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      syncStates: pulumi.decodeInput(
        map['syncStates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallFirewallStatusSyncState.fromMap,
        ),
      ),
      transitGatewayAttachmentSyncStates: pulumi.decodeInput(
        map['transitGatewayAttachmentSyncStates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallFirewallStatusTransitGatewayAttachmentSyncState.fromMap,
        ),
      ),
    );
  }
}
