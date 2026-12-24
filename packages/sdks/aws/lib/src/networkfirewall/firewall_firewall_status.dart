// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_firewall_status_sync_state.dart';
import 'firewall_firewall_status_transit_gateway_attachment_sync_state.dart';

class const FirewallFirewallStatus({
  /// Set of subnets configured for use by the firewall.
  final pulumi.Input<List<FirewallFirewallStatusSyncState>?>? syncStates,

  /// Set of transit gateway configured for use by the firewall.
  final pulumi.Input<
    List<FirewallFirewallStatusTransitGatewayAttachmentSyncState>?
  >?
  transitGatewayAttachmentSyncStates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'syncStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallFirewallStatusSyncState>,
            List<Map<String, dynamic>>
          >(
            syncStates,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallFirewallStatusSyncState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayAttachmentSyncStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallFirewallStatusTransitGatewayAttachmentSyncState>,
            List<Map<String, dynamic>>
          >(
            transitGatewayAttachmentSyncStates,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallFirewallStatusTransitGatewayAttachmentSyncState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      syncStates: pulumi.decodeOptionalInput(
        map['syncStates'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallFirewallStatusSyncState.fromMap,
        ),
      ),
      transitGatewayAttachmentSyncStates: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentSyncStates'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallFirewallStatusTransitGatewayAttachmentSyncState.fromMap,
        ),
      ),
    );
  }
}
