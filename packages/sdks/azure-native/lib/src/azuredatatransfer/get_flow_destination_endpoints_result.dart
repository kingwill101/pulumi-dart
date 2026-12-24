// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFlowDestinationEndpoints.
class const GetFlowDestinationEndpointsResult({
  /// The destination endpoints for the flow stream
  final List<String>? endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoints': ?endpoints};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
