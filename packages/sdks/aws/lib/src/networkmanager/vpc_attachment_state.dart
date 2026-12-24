// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_attachment_options.dart';

/// Input properties used for looking up and filtering VpcAttachment resources.
class const VpcAttachmentState({
  /// ARN of the attachment.
  final pulumi.Input<String?>? arn,

  /// Policy rule number associated with the attachment.
  final pulumi.Input<int?>? attachmentPolicyRuleNumber,

  /// Type of attachment.
  final pulumi.Input<String?>? attachmentType,

  /// ARN of a core network.
  final pulumi.Input<String?>? coreNetworkArn,

  /// ID of a core network for the VPC attachment.
  final pulumi.Input<String?>? coreNetworkId,

  /// Region where the edge is located.
  final pulumi.Input<String?>? edgeLocation,

  /// Options for the VPC attachment. See below.
  final pulumi.Input<VpcAttachmentOptions?>? options,

  /// ID of the attachment account owner.
  final pulumi.Input<String?>? ownerAccountId,

  /// Attachment resource ARN.
  final pulumi.Input<String?>? resourceArn,

  /// Routing policy label to apply to the VPC attachment for traffic routing decisions. Maximum length of 256 characters.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Name of the segment attachment.
  final pulumi.Input<String?>? segmentName,

  /// State of the attachment.
  final pulumi.Input<String?>? state,

  /// Subnet ARNs of the VPC attachment.
  final pulumi.Input<List<String>?>? subnetArns,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the VPC.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vpcArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachmentPolicyRuleNumber': ?attachmentPolicyRuleNumber,
      'attachmentType': ?attachmentType,
      'coreNetworkArn': ?coreNetworkArn,
      'coreNetworkId': ?coreNetworkId,
      'edgeLocation': ?edgeLocation,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            VpcAttachmentOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'ownerAccountId': ?ownerAccountId,
      'resourceArn': ?resourceArn,
      'routingPolicyLabel': ?routingPolicyLabel,
      'segmentName': ?segmentName,
      'state': ?state,
      'subnetArns': ?subnetArns,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcArn': ?vpcArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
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
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        VpcAttachmentOptions.fromMap,
      ),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      segmentName: pulumi.decodeOptionalInput(
        map['segmentName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetArns: pulumi.decodeOptionalInput(
        map['subnetArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcArn: pulumi.decodeOptionalInput(map['vpcArn'], pulumi.decodeString),
    );
  }
}
