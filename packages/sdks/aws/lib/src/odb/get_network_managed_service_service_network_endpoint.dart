// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkManagedServiceServiceNetworkEndpoint({
  /// Unique identifier of the VPC endpoint.
  required final pulumi.Input<String> vpcEndpointId,

  /// Type of the VPC endpoint.
  required final pulumi.Input<String> vpcEndpointType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcEndpointId': vpcEndpointId,
      'vpcEndpointType': vpcEndpointType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcEndpointType: pulumi.decodeInput(
        map['vpcEndpointType'],
        pulumi.decodeString,
      ),
    );
  }
}
