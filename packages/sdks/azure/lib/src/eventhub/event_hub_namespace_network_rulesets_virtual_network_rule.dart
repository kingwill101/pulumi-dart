// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventHubNamespaceNetworkRulesetsVirtualNetworkRule({
  /// Are missing virtual network service endpoints ignored?
  final pulumi.Input<bool?>? ignoreMissingVirtualNetworkServiceEndpoint,

  /// The id of the subnet to match on.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreMissingVirtualNetworkServiceEndpoint':
          ?ignoreMissingVirtualNetworkServiceEndpoint,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreMissingVirtualNetworkServiceEndpoint: pulumi.decodeOptionalInput(
        map['ignoreMissingVirtualNetworkServiceEndpoint'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
