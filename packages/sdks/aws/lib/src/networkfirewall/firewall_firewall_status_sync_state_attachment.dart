// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallFirewallStatusSyncStateAttachment({
  /// Identifier of the firewall endpoint that AWS Network Firewall has instantiated in the subnet. You use this to identify the firewall endpoint in the VPC route tables, when you redirect the VPC traffic through the endpoint.
  final pulumi.Input<String?>? endpointId,

  /// Unique identifier of the subnet that you've specified to be used for a firewall endpoint.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpointId': ?endpointId, 'subnetId': ?subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
