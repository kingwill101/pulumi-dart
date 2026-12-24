// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InterconnectAttachment that this route applies to.
class const InterconnectAttachmentResponse({
  /// Optional. Cloud region to install this policy-based route on interconnect attachment. Use `all` to install it on all interconnect attachments.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(region: pulumi.decodeInput(map['region'], pulumi.decodeString));
  }
}
