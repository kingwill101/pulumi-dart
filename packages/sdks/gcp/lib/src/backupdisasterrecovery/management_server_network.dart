// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagementServerNetwork({
  /// Network with format `projects/{{project_id}}/global/networks/{{network_id}}`
  required final pulumi.Input<String> network,

  /// Type of Network peeringMode
  /// Default value is `PRIVATE_SERVICE_ACCESS`.
  /// Possible values are: `PRIVATE_SERVICE_ACCESS`.
  final pulumi.Input<String?>? peeringMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network, 'peeringMode': ?peeringMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      peeringMode: pulumi.decodeOptionalInput(
        map['peeringMode'],
        pulumi.decodeString,
      ),
    );
  }
}
