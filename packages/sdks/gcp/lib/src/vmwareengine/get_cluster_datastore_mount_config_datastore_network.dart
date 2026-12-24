// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterDatastoreMountConfigDatastoreNetwork({
  /// Optional. The number of connections of the NFS volume.
  /// Supported from vsphere 8.0u1. Possible values are 1-4.
  /// Default value is 4.
  required final pulumi.Input<int> connectionCount,

  /// Optional. The Maximal Transmission Unit (MTU) of the datastore.
  /// MTU value can range from 1330-9000. If not set, system sets
  /// default MTU size to 1500.
  required final pulumi.Input<int> mtu,

  /// The resource name of the network peering, used to access the
  /// file share by clients on private cloud. Resource names are schemeless
  /// URIs that follow the conventions in
  /// https://cloud.google.com/apis/design/resource_names.
  /// e.g.
  /// projects/my-project/locations/us-central1/networkPeerings/my-network-peering
  required final pulumi.Input<String> networkPeering,

  /// The resource name of the subnet
  /// Resource names are schemeless URIs that follow the conventions in
  /// https://cloud.google.com/apis/design/resource_names.
  /// e.g. projects/my-project/locations/us-central1/subnets/my-subnet
  required final pulumi.Input<String> subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionCount': connectionCount,
      'mtu': mtu,
      'networkPeering': networkPeering,
      'subnet': subnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionCount: pulumi.decodeInput(
        map['connectionCount'],
        pulumi.decodeInt,
      ),
      mtu: pulumi.decodeInput(map['mtu'], pulumi.decodeInt),
      networkPeering: pulumi.decodeInput(
        map['networkPeering'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeInput(map['subnet'], pulumi.decodeString),
    );
  }
}
