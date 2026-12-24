// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterRemoteNetworkConfigRemoteNodeNetwork({
  /// List of network CIDRs that can contain pods that run Kubernetes webhooks on hybrid nodes.
  required final pulumi.Input<List<String>> cidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidrs': cidrs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
