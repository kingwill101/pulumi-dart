// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_datastore_mount_config_datastore_network.dart';

class const GetClusterDatastoreMountConfig({
  /// Optional. NFS is accessed by hosts in either read or readWrite mode
  /// Default value used will be READ_WRITE
  /// Possible values:
  /// READ_ONLY
  /// READ_WRITE
  required final pulumi.Input<String> accessMode,

  /// The resource name of the datastore to unmount.
  /// The datastore requested to be mounted should be in same region/zone as the
  /// cluster.
  /// Resource names are schemeless URIs that follow the conventions in
  /// https://cloud.google.com/apis/design/resource_names.
  /// For example:
  /// 'projects/my-project/locations/us-central1/datastores/my-datastore'
  required final pulumi.Input<String> datastore,

  /// The network configuration for the datastore.
  required final pulumi.Input<
    List<GetClusterDatastoreMountConfigDatastoreNetwork>
  >
  datastoreNetworks,

  /// File share name.
  required final pulumi.Input<String> fileShare,

  /// Optional. If set to true, the colocation requirement will be ignored.
  /// If set to false, the colocation requirement will be enforced.
  /// Colocation requirement is the requirement that the cluster must be in the
  /// same region/zone of datastore.
  required final pulumi.Input<bool> ignoreColocation,

  /// Optional. The NFS protocol supported by the NFS volume.
  /// Default value used will be NFS_V3
  /// Possible values:
  /// NFS_V3
  required final pulumi.Input<String> nfsVersion,

  /// Server IP addresses of the NFS volume.
  /// For NFS 3, you can only provide a single
  /// server IP address or DNS names.
  required final pulumi.Input<List<String>> servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': accessMode,
      'datastore': datastore,
      'datastoreNetworks':
          pulumi.Input.mapInputValue<
            List<GetClusterDatastoreMountConfigDatastoreNetwork>,
            List<Map<String, dynamic>>
          >(
            datastoreNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterDatastoreMountConfigDatastoreNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileShare': fileShare,
      'ignoreColocation': ignoreColocation,
      'nfsVersion': nfsVersion,
      'servers': servers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeInput(map['accessMode'], pulumi.decodeString),
      datastore: pulumi.decodeInput(map['datastore'], pulumi.decodeString),
      datastoreNetworks: pulumi.decodeInput(
        map['datastoreNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterDatastoreMountConfigDatastoreNetwork.fromMap,
        ),
      ),
      fileShare: pulumi.decodeInput(map['fileShare'], pulumi.decodeString),
      ignoreColocation: pulumi.decodeInput(
        map['ignoreColocation'],
        pulumi.decodeBool,
      ),
      nfsVersion: pulumi.decodeInput(map['nfsVersion'], pulumi.decodeString),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
