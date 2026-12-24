// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFlowDestinationEndpointPorts.
class const GetFlowDestinationEndpointPortsResult({
  /// The destination endpoint port for the flow stream
  final List<double>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ports': ?ports};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ports: pulumi.decodeOptional(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
