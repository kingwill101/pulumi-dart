// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_attachment_options.dart';

/// {@template pulumi_networkmanager_connect_attachment_connect_attachment_args_doc}
/// The set of arguments for ConnectAttachment.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_connect_attachment_connect_attachment_args_doc}
class const ConnectAttachmentArgs({
  /// ID of a core network where you want to create the attachment.
  required final pulumi.Input<String> coreNetworkId,

  /// Region where the edge is located.
  required final pulumi.Input<String> edgeLocation,

  /// Options block. See options for more information.
  required final pulumi.Input<ConnectAttachmentOptions> options,

  /// Routing policy label to apply to the Connect attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource.
  final pulumi.Input<String?>? routingPolicyLabel,

  /// Key-value tags for the attachment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the attachment between the two connections.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> transportAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'edgeLocation': edgeLocation,
      'options':
          pulumi.Input.mapInputValue<
            ConnectAttachmentOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'routingPolicyLabel': ?routingPolicyLabel,
      'tags': ?tags,
      'transportAttachmentId': transportAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      edgeLocation: pulumi.decodeInput(
        map['edgeLocation'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        ConnectAttachmentOptions.fromMap,
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transportAttachmentId: pulumi.decodeInput(
        map['transportAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
