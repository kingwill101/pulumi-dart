// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway.dart';
import 'load_balancer.dart';

/// A network profile for network settings of a ContainerGroupProfile. Used to manage load balancer and application gateway backend pools, specifically updating the IP addresses of CGs within the backend pool.
class const NetworkProfile({
  /// Application Gateway the CG profile will use to interact with CGs in a backend pool
  final pulumi.Input<ApplicationGateway?>? applicationGateway,

  /// LoadBalancer the CG profile will use to interact with CGs in a backend pool
  final pulumi.Input<LoadBalancer?>? loadBalancer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGateway':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGateway,
            Map<String, dynamic>
          >(applicationGateway, (value) => value.toMap()),
      'loadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancer,
            Map<String, dynamic>
          >(loadBalancer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGateway: pulumi.decodeOptionalObjectInput(
        map['applicationGateway'],
        ApplicationGateway.fromMap,
      ),
      loadBalancer: pulumi.decodeOptionalObjectInput(
        map['loadBalancer'],
        LoadBalancer.fromMap,
      ),
    );
  }
}
