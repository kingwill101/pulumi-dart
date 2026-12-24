// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnGatewayConnectionTrafficSelectorPolicy({
  /// A list of local address spaces in CIDR format for this VPN Gateway Connection.
  required final pulumi.Input<List<String>> localAddressRanges,

  /// A list of remote address spaces in CIDR format for this VPN Gateway Connection.
  required final pulumi.Input<List<String>> remoteAddressRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localAddressRanges': localAddressRanges,
      'remoteAddressRanges': remoteAddressRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localAddressRanges: pulumi.decodeInput(
        map['localAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteAddressRanges: pulumi.decodeInput(
        map['remoteAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
