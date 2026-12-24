// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityGatewayApplicationEndpointMatcher({
  /// Required. Hostname of the application.
  required final pulumi.Input<String> hostname,

  /// Optional. Ports of the application.
  required final pulumi.Input<List<int>> ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostname': hostname, 'ports': ports};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
