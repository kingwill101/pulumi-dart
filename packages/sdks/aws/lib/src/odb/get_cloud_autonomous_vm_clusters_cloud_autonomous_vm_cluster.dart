// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudAutonomousVmClustersCloudAutonomousVmCluster({
  /// ARN for the Exadata infrastructure.
  required final pulumi.Input<String> arn,

  /// Cloud exadata infrastructure ID associated with this cloud autonomous VM cluster.
  required final pulumi.Input<String> cloudExadataInfrastructureId,

  /// Display name of the Autonomous VM cluster.
  required final pulumi.Input<String> displayName,

  /// Unique identifier of the cloud autonomous vm cluster.
  required final pulumi.Input<String> id,

  /// Name of the OCI resource anchor associated with this Autonomous VM cluster.
  required final pulumi.Input<String> ociResourceAnchorName,

  /// URL for accessing the OCI console page for this Autonomous VM cluster.
  required final pulumi.Input<String> ociUrl,

  /// Oracle Cloud Identifier (OCID) of the Autonomous VM cluster.
  required final pulumi.Input<String> ocid,

  /// Unique identifier of the ODB network associated with this Autonomous VM cluster.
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
