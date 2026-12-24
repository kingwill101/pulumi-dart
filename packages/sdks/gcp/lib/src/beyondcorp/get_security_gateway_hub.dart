// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_gateway_hub_internet_gateway.dart';

class const GetSecurityGatewayHub({
  /// Internet Gateway configuration.
  required final pulumi.Input<List<GetSecurityGatewayHubInternetGateway>>
  internetGateways,
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetGateways':
          pulumi.Input.mapInputValue<
            List<GetSecurityGatewayHubInternetGateway>,
            List<Map<String, dynamic>>
          >(
            internetGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayHubInternetGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetGateways: pulumi.decodeInput(
        map['internetGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayHubInternetGateway.fromMap,
        ),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
