// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An traffic selector policy for a virtual network gateway connection.
class const TrafficSelectorPolicyResponse({
  /// A collection of local address spaces in CIDR format.
  required final pulumi.Input<List<String>> localAddressRanges,

  /// A collection of remote address spaces in CIDR format.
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
