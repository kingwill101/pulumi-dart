// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClustersCloudVmCluster({
  /// ARN for the cloud vm cluster.
  required final pulumi.Input<String> arn,

  /// ID of the Cloud Exadata Infrastructure.
  required final pulumi.Input<String> cloudExadataInfrastructureId,

  /// Display name of the VM cluster.
  required final pulumi.Input<String> displayName,

  /// Unique identifier of the cloud vm cluster.
  required final pulumi.Input<String> id,

  /// Name of the OCI Resource Anchor.
  required final pulumi.Input<String> ociResourceAnchorName,

  /// HTTPS link to the VM cluster in OCI.
  required final pulumi.Input<String> ociUrl,

  /// OCID of the VM cluster.
  required final pulumi.Input<String> ocid,

  /// ID of the ODB network.
  required final pulumi.Input<String> odbNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'cloudExadataInfrastructureId': cloudExadataInfrastructureId,
      'displayName': displayName,
      'id': id,
      'ociResourceAnchorName': ociResourceAnchorName,
      'ociUrl': ociUrl,
      'ocid': ocid,
      'odbNetworkId': odbNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      cloudExadataInfrastructureId: pulumi.decodeInput(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ociResourceAnchorName: pulumi.decodeInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      odbNetworkId: pulumi.decodeInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
