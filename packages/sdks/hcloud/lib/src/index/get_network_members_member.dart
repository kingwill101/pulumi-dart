// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkMembersMember({
  /// Additional IP addresses of the Resource within the Network.
  required final pulumi.Input<List<String>> aliasIps,

  /// ID of the Resource attached to the Network.
  required final pulumi.Input<int> id,

  /// IP address of the Resource within the Network.
  required final pulumi.Input<String> ip,

  /// Status of the Resource within the Network.
  required final pulumi.Input<String> status,

  /// IP range of the subnet the Resource is attached to.
  required final pulumi.Input<String> subnet,

  /// Type of the Resource attached to the Network.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasIps': aliasIps,
      'id': id,
      'ip': ip,
      'status': status,
      'subnet': subnet,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasIps: pulumi.decodeInput(
        map['aliasIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      subnet: pulumi.decodeInput(map['subnet'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
