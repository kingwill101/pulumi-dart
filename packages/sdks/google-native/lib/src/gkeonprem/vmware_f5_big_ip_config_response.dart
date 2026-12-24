// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents configuration parameters for an F5 BIG-IP load balancer.
class const VmwareF5BigIpConfigResponse({
  /// The load balancer's IP address.
  required final pulumi.Input<String> address,

  /// The preexisting partition to be used by the load balancer. This partition is usually created for the admin cluster for example: 'my-f5-admin-partition'.
  required final pulumi.Input<String> partition,

  /// The pool name. Only necessary, if using SNAT.
  required final pulumi.Input<String> snatPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'partition': partition,
      'snatPool': snatPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      partition: pulumi.decodeInput(map['partition'], pulumi.decodeString),
      snatPool: pulumi.decodeInput(map['snatPool'], pulumi.decodeString),
    );
  }
}
