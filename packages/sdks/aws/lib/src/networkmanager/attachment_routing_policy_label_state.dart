// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AttachmentRoutingPolicyLabel resources.
class const AttachmentRoutingPolicyLabelState({
  /// ID of the attachment to apply the routing policy label to.
  final pulumi.Input<String?>? attachmentId,

  /// ID of the core network containing the attachment.
  final pulumi.Input<String?>? coreNetworkId,

  /// Routing policy label to apply to the attachment.
  final pulumi.Input<String?>? routingPolicyLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': ?attachmentId,
      'coreNetworkId': ?coreNetworkId,
      'routingPolicyLabel': ?routingPolicyLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      coreNetworkId: pulumi.decodeOptionalInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      routingPolicyLabel: pulumi.decodeOptionalInput(
        map['routingPolicyLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
