// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_attachment_options.dart';

/// {@template pulumi_networkmanager_vpc_attachment_vpc_attachment_args_doc}
/// The set of arguments for VpcAttachment.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_vpc_attachment_vpc_attachment_args_doc}
class const VpcAttachmentArgs({
  /// ID of a core network for the VPC attachment.
  required final pulumi.Input<String> coreNetworkId,

  /// Options for the VPC attachment. See below.
  final pulumi.Input<VpcAttachmentOptions?>? options,

  /// Routing policy label to apply to the VPC attachment for traffic routing decisions. Maximum length of 256 characters.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Subnet ARNs of the VPC attachment.
  required final pulumi.Input<List<String>> subnetArns,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the VPC.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vpcArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            VpcAttachmentOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'routingPolicyLabel': ?routingPolicyLabel,
      'subnetArns': subnetArns,
      'tags': ?tags,
      'vpcArn': vpcArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        VpcAttachmentOptions.fromMap,
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      subnetArns: pulumi.decodeInput(
        map['subnetArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcArn: pulumi.decodeInput(map['vpcArn'], pulumi.decodeString),
    );
  }
}
