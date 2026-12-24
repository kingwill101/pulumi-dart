// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMulticastDomainAssociation({
  /// The ID of the subnet associated with the transit gateway multicast domain.
  required final pulumi.Input<String> subnetId,

  /// The ID of the transit gateway attachment.
  required final pulumi.Input<String> transitGatewayAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subnetId': subnetId,
      'transitGatewayAttachmentId': transitGatewayAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      transitGatewayAttachmentId: pulumi.decodeInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
