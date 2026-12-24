// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_firewall_status_sync_state_attachment.dart';

class const FirewallFirewallStatusSyncState({
  /// Nested list describing the attachment status of the firewall's association with a single VPC subnet.
  final pulumi.Input<List<FirewallFirewallStatusSyncStateAttachment>?>?
  attachments,

  /// Availability Zone where the subnet is configured.
  final pulumi.Input<String?>? availabilityZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachments':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallFirewallStatusSyncStateAttachment>,
            List<Map<String, dynamic>>
          >(
            attachments,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallFirewallStatusSyncStateAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZone': ?availabilityZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachments: pulumi.decodeOptionalInput(
        map['attachments'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallFirewallStatusSyncStateAttachment.fromMap,
        ),
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
    );
  }
}
