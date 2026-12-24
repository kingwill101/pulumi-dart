// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayConnectionTrafficSelectorPolicy({
  /// List of local CIDRs.
  required final pulumi.Input<List<String>> localAddressCidrs,

  /// List of remote CIDRs.
  required final pulumi.Input<List<String>> remoteAddressCidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localAddressCidrs': localAddressCidrs,
      'remoteAddressCidrs': remoteAddressCidrs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localAddressCidrs: pulumi.decodeInput(
        map['localAddressCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteAddressCidrs: pulumi.decodeInput(
        map['remoteAddressCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
