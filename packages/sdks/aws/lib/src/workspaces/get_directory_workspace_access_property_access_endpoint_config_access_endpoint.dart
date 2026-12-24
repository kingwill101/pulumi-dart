// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectoryWorkspaceAccessPropertyAccessEndpointConfigAccessEndpoint({
  /// Type of access endpoint.
  required final pulumi.Input<String> accessEndpointType,

  /// Identifier of the VPC endpoint that the access endpoint uses.
  required final pulumi.Input<String> vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpointType': accessEndpointType,
      'vpcEndpointId': vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpointType: pulumi.decodeInput(
        map['accessEndpointType'],
        pulumi.decodeString,
      ),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
