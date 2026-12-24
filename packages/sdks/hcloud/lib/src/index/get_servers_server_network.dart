// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServersServerNetwork({
  required final pulumi.Input<List<String>> aliasIps,
  required final pulumi.Input<String> ip,
  required final pulumi.Input<String> macAddress,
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
