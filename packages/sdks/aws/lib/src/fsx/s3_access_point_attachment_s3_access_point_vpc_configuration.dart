// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const S3AccessPointAttachmentS3AccessPointVpcConfiguration({
  /// VPC ID.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcId': ?vpcId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
