// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_firewall_status_sync_state_attachment.dart';

class const GetFirewallFirewallStatusSyncState({
  /// Nested list describing the attachment status of the firewall's association with a single VPC subnet.
  required final pulumi.Input<
    List<GetFirewallFirewallStatusSyncStateAttachment>
  >
  attachments,

  /// Availability Zone where the subnet is configured.
  required final pulumi.Input<String> availabilityZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachments':
          pulumi.Input.mapInputValue<
            List<GetFirewallFirewallStatusSyncStateAttachment>,
            List<Map<String, dynamic>>
          >(
            attachments,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallFirewallStatusSyncStateAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZone': availabilityZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachments: pulumi.decodeInput(
        map['attachments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallFirewallStatusSyncStateAttachment.fromMap,
        ),
      ),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
    );
  }
}
