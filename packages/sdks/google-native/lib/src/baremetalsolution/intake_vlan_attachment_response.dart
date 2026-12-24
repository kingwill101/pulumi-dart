// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GCP vlan attachment.
class const IntakeVlanAttachmentResponse({
  /// Attachment pairing key.
  required final pulumi.Input<String> pairingKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pairingKey': pairingKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pairingKey: pulumi.decodeInput(map['pairingKey'], pulumi.decodeString),
    );
  }
}
