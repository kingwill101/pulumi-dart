// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGatewayEndpointVersionNetwork({
  /// Region of the VPC
  required final pulumi.Input<String> region,

  /// UUID of a VPC owned by your team
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': region, 'vpcUuid': vpcUuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
