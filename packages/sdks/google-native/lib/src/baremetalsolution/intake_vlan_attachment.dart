// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GCP vlan attachment.
class const IntakeVlanAttachment({
  /// Identifier of the VLAN attachment.
  final pulumi.Input<String?>? id,

  /// Attachment pairing key.
  final pulumi.Input<String?>? pairingKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'pairingKey': ?pairingKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      pairingKey: pulumi.decodeOptionalInput(
        map['pairingKey'],
        pulumi.decodeString,
      ),
    );
  }
}
