// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityGatewayHubInternetGateway({
  /// (Output)
  /// Output only. List of IP addresses assigned to the Cloud NAT.
  final pulumi.Input<List<String>?>? assignedIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assignedIps': ?assignedIps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedIps: pulumi.decodeOptionalInput(
        map['assignedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
