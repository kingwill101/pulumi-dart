// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_instance_response.dart';
import 'gateway_operator_resource_requests_response.dart';

/// Properties of the Spring Cloud Gateway Operator.
class const GatewayOperatorPropertiesResponse({
  /// Collection of instances belong to Spring Cloud Gateway operator.
  required final pulumi.Input<List<GatewayInstanceResponse>> instances,

  /// The requested resource quantity for required CPU and Memory.
  required final pulumi.Input<GatewayOperatorResourceRequestsResponse>
  resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<GatewayInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  GatewayInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceRequests':
          pulumi.Input.mapInputValue<
            GatewayOperatorResourceRequestsResponse,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, GatewayInstanceResponse.fromMap),
      ),
      resourceRequests: pulumi.decodeObjectInput(
        map['resourceRequests'],
        GatewayOperatorResourceRequestsResponse.fromMap,
      ),
    );
  }
}
