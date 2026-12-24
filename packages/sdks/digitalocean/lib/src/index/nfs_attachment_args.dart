// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_nfs_attachment_nfs_attachment_args_doc}
/// The set of arguments for NfsAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_nfs_attachment_nfs_attachment_args_doc}
class const NfsAttachmentArgs({
  /// The region of the NFS share.
  required final pulumi.Input<String> region,

  /// The ID of the NFS share to attach.
  required final pulumi.Input<String> shareId,

  /// The ID of the VPC to attach the NFS share to.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': region,
      'shareId': shareId,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
