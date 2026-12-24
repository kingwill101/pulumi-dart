// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AttachmentAccepter resources.
class const AttachmentAccepterState({
  /// ID of the attachment.
  final pulumi.Input<String?>? attachmentId,

  /// Policy rule number associated with the attachment.
  final pulumi.Input<int?>? attachmentPolicyRuleNumber,

  /// Type of attachment. Valid values: `CONNECT`, `DIRECT_CONNECT_GATEWAY`, `SITE_TO_SITE_VPN`, `TRANSIT_GATEWAY_ROUTE_TABLE`, `VPC`.
  final pulumi.Input<String?>? attachmentType,

  /// ARN of the core network.
  final pulumi.Input<String?>? coreNetworkArn,

  /// ID of the core network.
  final pulumi.Input<String?>? coreNetworkId,

  /// Region where the edge is located. This is returned for all attachment types except Direct Connect gateway attachments, which instead return `edgeLocations`.
  final pulumi.Input<String?>? edgeLocation,

  /// Edge locations that the Direct Connect gateway is associated with. This is returned only for Direct Connect gateway attachments. All other attachment types return `edgeLocation`.
  final pulumi.Input<List<String>?>? edgeLocations,

  /// ID of the attachment account owner.
  final pulumi.Input<String?>? ownerAccountId,

  /// Attachment resource ARN.
  final pulumi.Input<String?>? resourceArn,

  /// Name of the segment attachment.
  final pulumi.Input<String?>? segmentName,

  /// State of the attachment.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': ?attachmentId,
      'attachmentPolicyRuleNumber': ?attachmentPolicyRuleNumber,
      'attachmentType': ?attachmentType,
      'coreNetworkArn': ?coreNetworkArn,
      'coreNetworkId': ?coreNetworkId,
      'edgeLocation': ?edgeLocation,
      'edgeLocations': ?edgeLocations,
      'ownerAccountId': ?ownerAccountId,
      'resourceArn': ?resourceArn,
      'segmentName': ?segmentName,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      attachmentPolicyRuleNumber: pulumi.decodeOptionalInput(
        map['attachmentPolicyRuleNumber'],
        pulumi.decodeInt,
      ),
      attachmentType: pulumi.decodeOptionalInput(
        map['attachmentType'],
        pulumi.decodeString,
      ),
      coreNetworkArn: pulumi.decodeOptionalInput(
        map['coreNetworkArn'],
        pulumi.decodeString,
      ),
      coreNetworkId: pulumi.decodeOptionalInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      edgeLocation: pulumi.decodeOptionalInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      edgeLocations: pulumi.decodeOptionalInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      segmentName: pulumi.decodeOptionalInput(
        map['segmentName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
