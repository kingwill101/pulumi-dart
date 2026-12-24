// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceMemcacheNode({
  /// (Output)
  /// Hostname or IP address of the Memcached node used by the clients to connect to the Memcached server on this node.
  final pulumi.Input<String?>? host,

  /// (Output)
  /// Identifier of the Memcached node. The node id does not include project or location like the Memcached instance name.
  final pulumi.Input<String?>? nodeId,

  /// (Output)
  /// The port number of the Memcached server on this node.
  final pulumi.Input<int?>? port,

  /// (Output)
  /// Current state of the Memcached node.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// Location (GCP Zone) for the Memcached node.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'nodeId': ?nodeId,
      'port': ?port,
      'state': ?state,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      nodeId: pulumi.decodeOptionalInput(map['nodeId'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
