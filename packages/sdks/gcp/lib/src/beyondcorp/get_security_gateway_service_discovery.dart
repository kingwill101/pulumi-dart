// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_gateway_service_discovery_api_gateway.dart';

class const GetSecurityGatewayServiceDiscovery({
  /// External API configuration.
  required final pulumi.Input<
    List<GetSecurityGatewayServiceDiscoveryApiGateway>
  >
  apiGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGateways':
          pulumi.Input.mapInputValue<
            List<GetSecurityGatewayServiceDiscoveryApiGateway>,
            List<Map<String, dynamic>>
          >(
            apiGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayServiceDiscoveryApiGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGateways: pulumi.decodeInput(
        map['apiGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayServiceDiscoveryApiGateway.fromMap,
        ),
      ),
    );
  }
}
