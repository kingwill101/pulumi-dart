// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerNetwork({
  /// (list) A list of alias IP addresses assigned to the server in the network.
  required final pulumi.Input<List<String>> aliasIps,

  /// (string) The server's IP address within the network.
  required final pulumi.Input<String> ip,

  /// (string) The MAC address associated with the server's private network interface.
  required final pulumi.Input<String> macAddress,

  /// (int) The unique identifier for the network.
  required final pulumi.Input<int> networkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasIps': aliasIps,
      'ip': ip,
      'macAddress': macAddress,
      'networkId': networkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasIps: pulumi.decodeInput(
        map['aliasIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeInt),
    );
  }
}
