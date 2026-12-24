// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalAdminPortConfig is the specification of load balancer ports.
class const BareMetalAdminPortConfig({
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
