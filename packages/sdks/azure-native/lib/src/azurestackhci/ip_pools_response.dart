// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The dnsServers of a device.
class const IpPoolsResponse({
  /// Ending IP address for the management network. A minimum of six free, contiguous IPv4 addresses (excluding your host IPs) are needed for infrastructure services such as clustering.
  final pulumi.Input<String?>? endingAddress,

  /// Starting IP address for the management network. A minimum of six free, contiguous IPv4 addresses (excluding your host IPs) are needed for infrastructure services such as clustering.
  final pulumi.Input<String?>? startingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endingAddress': ?endingAddress,
      'startingAddress': ?startingAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endingAddress: pulumi.decodeOptionalInput(
        map['endingAddress'],
        pulumi.decodeString,
      ),
      startingAddress: pulumi.decodeOptionalInput(
        map['startingAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
