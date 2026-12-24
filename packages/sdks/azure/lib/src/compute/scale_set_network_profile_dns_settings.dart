// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetNetworkProfileDnsSettings({
  /// Specifies an array of DNS servers.
  required final pulumi.Input<List<String>> dnsServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dnsServers': dnsServers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
