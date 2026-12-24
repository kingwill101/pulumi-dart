// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IngressPointNetworkConfigurationPrivateNetworkConfiguration({
  /// Identifier of the VPC endpoint to associate with the ingress point.
  required final pulumi.Input<String> vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcEndpointId': vpcEndpointId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
