// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for disk for that pool is using
class const DiskResponse({
  /// ID is the disk identifier visible to the OS. It is typically the WWN or disk ID in formats such as eui.e8238fa6bf530001001b448b45263379 or 0x5002cf6cbc5dd460
  required final pulumi.Input<String> id,

  /// Reference is the location of the disk in an external system.
  required final pulumi.Input<String> reference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'reference': reference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      reference: pulumi.decodeInput(map['reference'], pulumi.decodeString),
    );
  }
}
