// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomRoutingEndpointGroupEndpointConfiguration({
  /// ID for the endpoint. For custom routing accelerators, this is the VPC subnet ID.
  final pulumi.Input<String?>? endpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpointId': ?endpointId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
