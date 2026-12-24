// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dx_gateway_attachment_timeouts.dart';

/// {@template pulumi_networkmanager_dx_gateway_attachment_dx_gateway_attachment_args_doc}
/// The set of arguments for DxGatewayAttachment.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_dx_gateway_attachment_dx_gateway_attachment_args_doc}
class const DxGatewayAttachmentArgs({
  /// ID of the Cloud WAN core network to which the Direct Connect gateway attachment should be attached.
  required final pulumi.Input<String> coreNetworkId,

  /// ARN of the Direct Connect gateway attachment.
  required final pulumi.Input<String> directConnectGatewayArn,

  /// One or more core network edge locations to associate with the Direct Connect gateway attachment.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<String>> edgeLocations,

  /// Routing policy label to apply to the Direct Connect Gateway attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<DxGatewayAttachmentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'directConnectGatewayArn': directConnectGatewayArn,
      'edgeLocations': edgeLocations,
      'routingPolicyLabel': ?routingPolicyLabel,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DxGatewayAttachmentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      directConnectGatewayArn: pulumi.decodeInput(
        map['directConnectGatewayArn'],
        pulumi.decodeString,
      ),
      edgeLocations: pulumi.decodeInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DxGatewayAttachmentTimeouts.fromMap,
      ),
    );
  }
}
