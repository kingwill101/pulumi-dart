// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_dedicated_gateway_regional_service_resource_response.dart';

/// Properties for SqlDedicatedGatewayServiceResource.
class const SqlDedicatedGatewayServiceResourcePropertiesResponse({
  /// Time of the last state change (ISO-8601 format).
  required final pulumi.Input<String> creationTime,

  /// DedicatedGatewayType for the service.
  final pulumi.Input<String?>? dedicatedGatewayType,

  /// Instance count for the service.
  final pulumi.Input<int?>? instanceCount,

  /// Instance type for the service.
  final pulumi.Input<String?>? instanceSize,

  /// An array that contains all of the locations for the service.
  required final pulumi.Input<
    List<SqlDedicatedGatewayRegionalServiceResourceResponse>
  >
  locations,

  /// ServiceType for the service.
  /// Expected value is 'SqlDedicatedGateway'.
  required final pulumi.Input<String> serviceType,

  /// SqlDedicatedGateway endpoint for the service.
  final pulumi.Input<String?>? sqlDedicatedGatewayEndpoint,

  /// Describes the status of a service.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': creationTime,
      'dedicatedGatewayType': ?dedicatedGatewayType,
      'instanceCount': ?instanceCount,
      'instanceSize': ?instanceSize,
      'locations':
          pulumi.Input.mapInputValue<
            List<SqlDedicatedGatewayRegionalServiceResourceResponse>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  SqlDedicatedGatewayRegionalServiceResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceType': serviceType,
      'sqlDedicatedGatewayEndpoint': ?sqlDedicatedGatewayEndpoint,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      dedicatedGatewayType: pulumi.decodeOptionalInput(
        map['dedicatedGatewayType'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSize: pulumi.decodeOptionalInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlDedicatedGatewayRegionalServiceResourceResponse.fromMap,
        ),
      ),
      serviceType: pulumi.decodeInput(map['serviceType'], pulumi.decodeString),
      sqlDedicatedGatewayEndpoint: pulumi.decodeOptionalInput(
        map['sqlDedicatedGatewayEndpoint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
