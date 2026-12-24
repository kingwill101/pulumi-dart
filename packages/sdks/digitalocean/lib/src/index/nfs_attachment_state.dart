// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NfsAttachment resources.
class const NfsAttachmentState({
  /// The region of the NFS share.
  final pulumi.Input<String?>? region,

  /// The ID of the NFS share to attach.
  final pulumi.Input<String?>? shareId,

  /// The ID of the VPC to attach the NFS share to.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'shareId': ?shareId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
