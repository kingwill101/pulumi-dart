// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterRemoteNetworkConfigRemoteNodeNetworks({
  /// List of network CIDRs that can contain hybrid nodes.
  final pulumi.Input<List<String>?>? cidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidrs': ?cidrs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
