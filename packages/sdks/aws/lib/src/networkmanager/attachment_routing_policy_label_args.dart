// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_attachment_routing_policy_label_attachment_routing_policy_label_args_doc}
/// The set of arguments for AttachmentRoutingPolicyLabel.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_attachment_routing_policy_label_attachment_routing_policy_label_args_doc}
class const AttachmentRoutingPolicyLabelArgs({
  /// ID of the attachment to apply the routing policy label to.
  required final pulumi.Input<String> attachmentId,

  /// ID of the core network containing the attachment.
  required final pulumi.Input<String> coreNetworkId,

  /// Routing policy label to apply to the attachment.
  required final pulumi.Input<String> routingPolicyLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': attachmentId,
      'coreNetworkId': coreNetworkId,
      'routingPolicyLabel': routingPolicyLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      routingPolicyLabel: pulumi.decodeInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
