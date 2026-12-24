// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_gateway_service_discovery_api_gateway_resource_override.dart';

class const GetSecurityGatewayServiceDiscoveryApiGateway({
  /// Enables fetching resource model updates to alter service behavior per Chrome profile.
  required final pulumi.Input<
    List<GetSecurityGatewayServiceDiscoveryApiGatewayResourceOverride>
  >
  resourceOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceOverrides':
          pulumi.Input.mapInputValue<
            List<GetSecurityGatewayServiceDiscoveryApiGatewayResourceOverride>,
            List<Map<String, dynamic>>
          >(
            resourceOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityGatewayServiceDiscoveryApiGatewayResourceOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceOverrides: pulumi.decodeInput(
        map['resourceOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayServiceDiscoveryApiGatewayResourceOverride.fromMap,
        ),
      ),
    );
  }
}
