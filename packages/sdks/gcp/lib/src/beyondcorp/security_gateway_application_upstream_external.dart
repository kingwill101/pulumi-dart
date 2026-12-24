// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_application_upstream_external_endpoint.dart';

class const SecurityGatewayApplicationUpstreamExternal({
  /// List of the endpoints to forward traffic to.
  /// Structure is documented below.
  required final pulumi.Input<
    List<SecurityGatewayApplicationUpstreamExternalEndpoint>
  >
  endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints':
          pulumi.Input.mapInputValue<
            List<SecurityGatewayApplicationUpstreamExternalEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityGatewayApplicationUpstreamExternalEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityGatewayApplicationUpstreamExternalEndpoint.fromMap,
        ),
      ),
    );
  }
}
