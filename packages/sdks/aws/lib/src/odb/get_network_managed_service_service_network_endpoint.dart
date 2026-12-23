// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetNetworkManagedServiceServiceNetworkEndpoint {
  /// Unique identifier of the VPC endpoint.
  final pulumi.Input<String> vpcEndpointId;
  /// Type of the VPC endpoint.
  final pulumi.Input<String> vpcEndpointType;

  /// Creates a new [GetNetworkManagedServiceServiceNetworkEndpoint].
  /// [vpcEndpointId] Unique identifier of the VPC endpoint.
  /// [vpcEndpointType] Type of the VPC endpoint.
  const GetNetworkManagedServiceServiceNetworkEndpoint({
    required this.vpcEndpointId,
    required this.vpcEndpointType,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcEndpointId': vpcEndpointId,
      'vpcEndpointType': vpcEndpointType,
    };
  }

  factory GetNetworkManagedServiceServiceNetworkEndpoint.fromMap(Map<String, dynamic> map) {
    return GetNetworkManagedServiceServiceNetworkEndpoint(
      vpcEndpointId: pulumi.Input.fromValue(map['vpcEndpointId'] as String),
      vpcEndpointType: pulumi.Input.fromValue(map['vpcEndpointType'] as String),
    );
  }
}
