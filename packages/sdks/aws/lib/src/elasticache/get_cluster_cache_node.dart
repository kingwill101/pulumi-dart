// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterCacheNode({
  required final pulumi.Input<String> address,

  /// Availability Zone for the cache cluster.
  required final pulumi.Input<String> availabilityZone,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> outpostArn,

  /// The port number on which each of the cache nodes will
  /// accept connections.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'availabilityZone': availabilityZone,
      'id': id,
      'outpostArn': outpostArn,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      outpostArn: pulumi.decodeInput(map['outpostArn'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
