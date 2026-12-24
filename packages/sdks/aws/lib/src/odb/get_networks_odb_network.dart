// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworksOdbNetwork({
  /// ARN of the odb network resource.
  required final pulumi.Input<String> arn,

  /// Display name for the network resource.
  required final pulumi.Input<String> displayName,

  /// Unique identifier of the odb network resource.
  required final pulumi.Input<String> id,

  /// Unique identifier of the OCI network anchor for the ODB network.
  required final pulumi.Input<String> ociNetworkAnchorId,

  /// Unique identifier  Oracle Cloud ID (OCID) of the OCI VCN for the ODB network.
  required final pulumi.Input<String> ociVcnId,

  /// URL of the OCI VCN for the ODB network.
  required final pulumi.Input<String> ociVcnUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'displayName': displayName,
      'id': id,
      'ociNetworkAnchorId': ociNetworkAnchorId,
      'ociVcnId': ociVcnId,
      'ociVcnUrl': ociVcnUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ociNetworkAnchorId: pulumi.decodeInput(
        map['ociNetworkAnchorId'],
        pulumi.decodeString,
      ),
      ociVcnId: pulumi.decodeInput(map['ociVcnId'], pulumi.decodeString),
      ociVcnUrl: pulumi.decodeInput(map['ociVcnUrl'], pulumi.decodeString),
    );
  }
}
