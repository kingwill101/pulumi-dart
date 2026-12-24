// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatastoreNfsDatastoreThirdPartyFileService({
  /// Required
  /// Mount Folder name
  required final pulumi.Input<String> fileShare,

  /// Required to identify vpc peering used for NFS access
  /// network name of NFS's vpc
  /// e.g. projects/project-id/global/networks/my-network_id
  required final pulumi.Input<String> network,

  /// Server IP addresses of the NFS file service.
  /// NFS v3, provide a single IP address or DNS name.
  /// Multiple servers can be supported in future when NFS 4.1 protocol support
  /// is enabled.
  required final pulumi.Input<List<String>> servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileShare': fileShare,
      'network': network,
      'servers': servers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileShare: pulumi.decodeInput(map['fileShare'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
