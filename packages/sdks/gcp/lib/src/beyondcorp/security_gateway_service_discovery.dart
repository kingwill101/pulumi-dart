// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_service_discovery_api_gateway.dart';

class const SecurityGatewayServiceDiscovery({
  /// External API configuration.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayServiceDiscoveryApiGateway?>? apiGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayServiceDiscoveryApiGateway,
            Map<String, dynamic>
          >(apiGateway, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGateway: pulumi.decodeOptionalObjectInput(
        map['apiGateway'],
        SecurityGatewayServiceDiscoveryApiGateway.fromMap,
      ),
    );
  }
}
