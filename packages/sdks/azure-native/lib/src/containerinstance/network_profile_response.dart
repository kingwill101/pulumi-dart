// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_response.dart';
import 'load_balancer_response.dart';

/// A network profile for network settings of a ContainerGroupProfile. Used to manage load balancer and application gateway backend pools, specifically updating the IP addresses of CGs within the backend pool.
class const NetworkProfileResponse({
  /// Application Gateway the CG profile will use to interact with CGs in a backend pool
  final pulumi.Input<ApplicationGatewayResponse?>? applicationGateway,

  /// LoadBalancer the CG profile will use to interact with CGs in a backend pool
  final pulumi.Input<LoadBalancerResponse?>? loadBalancer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGateway':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayResponse,
            Map<String, dynamic>
          >(applicationGateway, (value) => value.toMap()),
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerResponse,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGateway: pulumi.decodeOptionalObjectInput(
        map['applicationGateway'],
        ApplicationGatewayResponse.fromMap,
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        LoadBalancerResponse.fromMap,
      ),
    );
  }
}
