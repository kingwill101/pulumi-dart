// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TargetEndpoint object that forms a traffic endpoint.
class const TargetEndpointResponse({
  /// The Ports to be allowed for the FQDN.
  final pulumi.Input<List<int>?>? ports,

  /// The FQDN for traffic endpoint.
  final pulumi.Input<String?>? targetFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ports': ?ports, 'targetFqdn': ?targetFqdn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      targetFqdn: pulumi.decodeOptionalInput(
        map['targetFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
