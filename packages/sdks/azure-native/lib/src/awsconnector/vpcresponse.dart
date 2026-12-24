// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VPC
class const VPCResponse({
  /// *Private hosted zones only:* The ID of an Amazon VPC.  For public hosted zones, omit ``VPCs``, ``VPCId``, and ``VPCRegion``.
  final pulumi.Input<String?>? vpcId,

  /// *Private hosted zones only:* The region that an Amazon VPC was created in.  For public hosted zones, omit ``VPCs``, ``VPCId``, and ``VPCRegion``.
  final pulumi.Input<String?>? vpcRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcId': ?vpcId, 'vpcRegion': ?vpcRegion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcRegion: pulumi.decodeOptionalInput(
        map['vpcRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
