// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallFirewallStatusSyncStateAttachment({
  /// Identifier of the firewall endpoint that AWS Network Firewall has instantiated in the subnet. You use this to identify the firewall endpoint in the VPC route tables, when you redirect the VPC traffic through the endpoint.
  required final pulumi.Input<String> endpointId,

  /// Current status of the firewall endpoint instantiation in the subnet.
  required final pulumi.Input<String> status,

  /// Message providing additional information about the current status.
  required final pulumi.Input<String> statusMessage,

  /// Unique identifier for the subnet.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointId': endpointId,
      'status': status,
      'statusMessage': statusMessage,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointId: pulumi.decodeInput(map['endpointId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
