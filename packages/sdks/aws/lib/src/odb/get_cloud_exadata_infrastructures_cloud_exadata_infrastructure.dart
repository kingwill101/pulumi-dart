// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudExadataInfrastructuresCloudExadataInfrastructure({
  /// ARN for the Exadata infrastructure.
  required final pulumi.Input<String> arn,

  /// Display name of the Exadata infrastructure.
  required final pulumi.Input<String> displayName,

  /// Unique identifier of the Exadata infrastructure.
  required final pulumi.Input<String> id,

  /// Name of the OCI resource anchor for the Exadata infrastructure.
  required final pulumi.Input<String> ociResourceAnchorName,

  /// HTTPS link to the Exadata infrastructure in OCI.
  required final pulumi.Input<String> ociUrl,

  /// OCID of the Exadata infrastructure in OCI.
  required final pulumi.Input<String> ocid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'displayName': displayName,
      'id': id,
      'ociResourceAnchorName': ociResourceAnchorName,
      'ociUrl': ociUrl,
      'ocid': ocid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ociResourceAnchorName: pulumi.decodeInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
    );
  }
}
