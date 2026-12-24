// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies load balancer ports for the bare metal user cluster.
class const BareMetalPortConfig({
  /// The port that control plane hosted load balancers will listen on.
  final pulumi.Input<int?>? controlPlaneLoadBalancerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneLoadBalancerPort': ?controlPlaneLoadBalancerPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneLoadBalancerPort: pulumi.decodeOptionalInput(
        map['controlPlaneLoadBalancerPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
