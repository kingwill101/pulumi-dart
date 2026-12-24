// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNetworkConfigurationEgressConfiguration({
  /// Type of egress configuration. Valid values are: `DEFAULT` and `VPC`.
  final pulumi.Input<String?>? egressType,

  /// ARN of the App Runner VPC connector that you want to associate with your App Runner service. Only valid when `EgressType = VPC`.
  final pulumi.Input<String?>? vpcConnectorArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressType': ?egressType,
      'vpcConnectorArn': ?vpcConnectorArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressType: pulumi.decodeOptionalInput(
        map['egressType'],
        pulumi.decodeString,
      ),
      vpcConnectorArn: pulumi.decodeOptionalInput(
        map['vpcConnectorArn'],
        pulumi.decodeString,
      ),
    );
  }
}
