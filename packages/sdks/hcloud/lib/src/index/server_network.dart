// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerNetwork({
  /// Alias IPs the server should have in the Network.
  ///
  /// There is a bug with Terraform `1.4+` which causes the network to be detached & attached on every apply. Set `aliasIps = []` to avoid this. See #650 for details.
  final pulumi.Input<List<String>?>? aliasIps,

  /// Specify the IP the server should get in the network
  final pulumi.Input<String?>? ip,

  /// (Optional, string) The MAC address the private interface of the server has
  final pulumi.Input<String?>? macAddress,

  /// ID of the network to attach the server to. Using `subnetId` is preferred. When used alone without `subnetId`, the server will be attached to the last subnet (ordered by `ipRange`), which may be unpredictable.
  final pulumi.Input<int?>? networkId,

  /// ID of the network subnet to attach the server to.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasIps': ?aliasIps,
      'ip': ?ip,
      'macAddress': ?macAddress,
      'networkId': ?networkId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasIps: pulumi.decodeOptionalInput(
        map['aliasIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeOptionalInput(map['networkId'], pulumi.decodeInt),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
