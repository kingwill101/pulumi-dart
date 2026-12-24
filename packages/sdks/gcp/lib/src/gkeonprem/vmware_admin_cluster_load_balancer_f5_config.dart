// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterLoadBalancerF5Config({
  /// The load balancer's IP address.
  final pulumi.Input<String?>? address,

  /// he preexisting partition to be used by the load balancer. T
  /// his partition is usually created for the admin cluster for example:
  /// 'my-f5-admin-partition'.
  final pulumi.Input<String?>? partition,

  /// The pool name. Only necessary, if using SNAT.
  final pulumi.Input<String?>? snatPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'partition': ?partition,
      'snatPool': ?snatPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      partition: pulumi.decodeOptionalInput(
        map['partition'],
        pulumi.decodeString,
      ),
      snatPool: pulumi.decodeOptionalInput(
        map['snatPool'],
        pulumi.decodeString,
      ),
    );
  }
}
