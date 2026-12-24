// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_proxy_endpoint_filter.dart';

/// {@template pulumi_index_get_zero_trust_gateway_proxy_endpoint_get_zero_trust_gateway_proxy_endpoint_args_doc}
/// Arguments for getZeroTrustGatewayProxyEndpoint.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_gateway_proxy_endpoint_get_zero_trust_gateway_proxy_endpoint_args_doc}
class const GetZeroTrustGatewayProxyEndpointArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustGatewayProxyEndpointFilter?>? filter,
  final pulumi.Input<String?>? proxyEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustGatewayProxyEndpointFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'proxyEndpointId': ?proxyEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustGatewayProxyEndpointFilter.fromMap,
      ),
      proxyEndpointId: pulumi.decodeOptionalInput(
        map['proxyEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
